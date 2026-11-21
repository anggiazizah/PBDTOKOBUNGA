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

    // Semua SP di bawah mengatur transaksinya sendiri: JANGAN dibungkus DB::transaction().
    public function createOrder(int $userId, int $vendorId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Pilih minimal satu barang dengan jumlah lebih dari 0.');
        }

        $rows = DB::select(
            'CALL sp_buat_pengadaan(?, ?, ?)',
            [$userId, $vendorId, $this->toJson($quantities)]
        );

        return (int) $rows[0]->idpengadaan;
    }

    public function cancelOrder(int $id): void
    {
        DB::statement('CALL sp_batalkan_pengadaan(?)', [$id]);
    }

    public function receive(int $userId, int $orderId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Isi jumlah yang diterima untuk minimal satu barang.');
        }

        $rows = DB::select(
            'CALL sp_terima_barang(?, ?, ?)',
            [$userId, $orderId, $this->toJson($quantities)]
        );

        return (int) $rows[0]->idpenerimaan;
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

    // [idbarang => jumlah] menjadi JSON untuk parameter SP
    private function toJson(array $quantities): string
    {
        ksort($quantities);
        $items = [];
        foreach ($quantities as $id => $qty) {
            $items[] = ['idbarang' => (int) $id, 'jumlah' => (int) $qty];
        }

        return json_encode($items);
    }
}
