<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class ShopRepository
{
    public function activeMargin(): ?object
    {
        $rows = DB::select('SELECT * FROM v_margin_aktif');

        return $rows[0] ?? null;
    }

    // harga sudah termasuk margin aktif (dihitung fn_harga_jual di database)
    public function catalog(): array
    {
        return DB::select('SELECT * FROM v_katalog_jual ORDER BY nama');
    }

    // Pengecekan ada di sini; database hanya menyimpan (sp_buat_penjualan dan sp_tambah_detail_penjualan) dan menjaga stok (CHECK chk_stock).
    public function checkout(int $userId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Pilih minimal satu barang dengan jumlah lebih dari 0.');
        }
        if ($this->activeMargin() === null) {
            throw new \RuntimeException('Belum ada margin aktif. Hubungi admin.');
        }

        $katalog = [];
        foreach ($this->catalog() as $row) {
            $katalog[(int) $row->idbarang] = $row;
        }

        ksort($quantities);
        foreach ($quantities as $id => $qty) {
            $row = $katalog[(int) $id] ?? null;

            if ($row === null) {
                throw new \RuntimeException('Ada barang yang tidak tersedia lagi. Muat ulang halaman.');
            }
            if ((int) $qty > (int) $row->stok) {
                throw new \RuntimeException("Stok {$row->nama} tidak cukup (tersisa {$row->stok}).");
            }
        }

        // Transaksi dipegang Laravel: kalau ada yang gagal, semuanya dibatalkan otomatis.
        return DB::transaction(function () use ($userId, $quantities) {
            DB::statement('CALL sp_buat_penjualan(?)', [$userId]);
            $id = (int) DB::select('SELECT LAST_INSERT_ID() AS id')[0]->id;

            ksort($quantities);
            foreach ($quantities as $idBarang => $jumlah) {
                DB::statement('CALL sp_tambah_detail_penjualan(?, ?, ?)', [$id, (int) $idBarang, (int) $jumlah]);
            }

            return $id;
        });
    }

    // $userId null = semua transaksi
    public function sales(?int $userId): array
    {
        if ($userId === null) {
            return DB::select('SELECT * FROM v_riwayat_penjualan ORDER BY idpenjualan DESC');
        }

        return DB::select(
            'SELECT * FROM v_riwayat_penjualan WHERE iduser = ? ORDER BY idpenjualan DESC',
            [$userId]
        );
    }

    public function sale(int $id): ?object
    {
        $rows = DB::select('SELECT * FROM v_riwayat_penjualan WHERE idpenjualan = ?', [$id]);

        return $rows[0] ?? null;
    }

    public function saleItems(int $id): array
    {
        return DB::select(
            'SELECT * FROM v_penjualan_item WHERE penjualan_idpenjualan = ? ORDER BY iddetail_penjualan',
            [$id]
        );
    }
}