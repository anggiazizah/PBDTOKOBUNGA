<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class ProcurementRepository
{
    public function activeVendors(): array
    {
        return DB::select('SELECT * FROM v_vendor_aktif ORDER BY nama_vendor');
    }

    // barang aktif beserta harga acuan beli dan stok terakhir
    public function catalog(): array
    {
        return DB::select('SELECT * FROM v_stok_barang WHERE status = 1 ORDER BY nama');
    }

    public function orders(?string $status = null): array
    {
        if ($status === null) {
            return DB::select('SELECT * FROM v_pengadaan ORDER BY idpengadaan DESC');
        }

        return DB::select(
            'SELECT * FROM v_pengadaan WHERE status = ? ORDER BY idpengadaan DESC',
            [$status]
        );
    }

    public function order(int $id): ?object
    {
        $rows = DB::select('SELECT * FROM v_pengadaan WHERE idpengadaan = ?', [$id]);

        return $rows[0] ?? null;
    }

    // jumlah dipesan, jumlah yang sudah diterima, dan stok sekarang
    public function orderItems(int $id): array
    {
        return DB::select(
            'SELECT * FROM v_pengadaan_item WHERE idpengadaan = ? ORDER BY iddetail_pengadaan',
            [$id]
        );
    }

    // Transaksi dipegang Laravel (DB::transaction): kalau satu langkah gagal, semuanya dibatalkan.
    // SP tidak boleh berisi START TRANSACTION/COMMIT karena akan meng-commit transaksi ini.
    // Pengecekan (vendor, barang, status, sisa pesanan) dilakukan di sini, bukan di SP.
    public function createOrder(int $userId, int $vendorId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Pilih minimal satu barang dengan jumlah lebih dari 0.');
        }

        $vendorAktif = array_filter($this->activeVendors(), fn ($v) => (int) $v->idvendor === $vendorId);
        if ($vendorAktif === []) {
            throw new \RuntimeException('Pilih vendor yang aktif.');
        }

        $aktif = array_map(fn ($b) => (int) $b->idbarang, $this->catalog());
        foreach (array_keys($quantities) as $id) {
            if (!in_array((int) $id, $aktif, true)) {
                throw new \RuntimeException('Ada barang yang tidak aktif lagi. Muat ulang halaman.');
            }
        }

        return DB::transaction(function () use ($userId, $vendorId, $quantities) {
            $rows = DB::select('CALL sp_buat_pengadaan(?, ?, ?)', [$userId, $vendorId, $this->daftar($quantities)]);

            return (int) $rows[0]->idpengadaan;
        });
    }

    public function cancelOrder(int $id): void
    {
        $order = $this->order($id);

        if ($order === null) {
            throw new \RuntimeException('Pengadaan tidak ditemukan.');
        }
        if ($order->status !== 'P') {
            throw new \RuntimeException('Hanya pengadaan yang masih menunggu barang yang bisa dibatalkan.');
        }
        if ((int) $order->jml_penerimaan > 0) {
            throw new \RuntimeException('Pengadaan ini sudah pernah diterima sebagian, tidak bisa dibatalkan.');
        }

        DB::statement('CALL sp_batalkan_pengadaan(?)', [$id]);
    }

    public function receive(int $userId, int $orderId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Isi jumlah yang diterima untuk minimal satu barang.');
        }

        $order = $this->order($orderId);

        if ($order === null) {
            throw new \RuntimeException('Pengadaan tidak ditemukan.');
        }
        if ($order->status !== 'P') {
            throw new \RuntimeException('Pengadaan ini sudah selesai atau dibatalkan.');
        }

        $item = [];
        foreach ($this->orderItems($orderId) as $row) {
            $item[(int) $row->idbarang] = $row;
        }

        ksort($quantities);
        foreach ($quantities as $id => $qty) {
            $row = $item[(int) $id] ?? null;

            if ($row === null) {
                throw new \RuntimeException('Ada barang yang tidak termasuk dalam pengadaan ini.');
            }

            $sisa = (int) $row->jumlah - (int) $row->diterima;
            if ((int) $qty > $sisa) {
                throw new \RuntimeException("Jumlah {$row->nama} melebihi sisa pesanan (sisa $sisa).");
            }
        }

        return DB::transaction(function () use ($userId, $orderId, $quantities) {
            $rows = DB::select('CALL sp_terima_barang(?, ?, ?)', [$userId, $orderId, $this->daftar($quantities)]);

            return (int) $rows[0]->idpenerimaan;
        });
    }

    public function receipts(): array
    {
        return DB::select('SELECT * FROM v_penerimaan ORDER BY idpenerimaan DESC');
    }

    public function receipt(int $id): ?object
    {
        $rows = DB::select('SELECT * FROM v_penerimaan WHERE idpenerimaan = ?', [$id]);

        return $rows[0] ?? null;
    }

    public function receiptItems(int $id): array
    {
        return DB::select(
            'SELECT * FROM v_penerimaan_item WHERE idpenerimaan = ? ORDER BY iddetail_penerimaan',
            [$id]
        );
    }

    // [idbarang => jumlah] menjadi teks '3:20,6:15' untuk parameter SP
    private function daftar(array $quantities): string
    {
        ksort($quantities);

        $pasang = [];
        foreach ($quantities as $id => $qty) {
            $pasang[] = (int) $id . ':' . (int) $qty;
        }

        return implode(',', $pasang);
    }
}