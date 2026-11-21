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

    public function checkout(int $userId, array $quantities): int
    {
        if ($quantities === []) {
            throw new \RuntimeException('Pilih minimal satu barang dengan jumlah lebih dari 0.');
        }

        ksort($quantities);
        $items = [];
        foreach ($quantities as $id => $qty) {
            $items[] = ['idbarang' => (int) $id, 'jumlah' => (int) $qty];
        }

        $rows = DB::select('CALL sp_checkout(?, ?)', [$userId, json_encode($items)]);

        return (int) $rows[0]->idpenjualan;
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
