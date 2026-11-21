<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class KartuStokRepository
{
    // isi dropdown filter: semua barang, termasuk yang nonaktif
    public function barang(): array
    {
        return DB::select('SELECT idbarang, nama FROM v_barang ORDER BY nama');
    }

    // Satu barang: urut dari yang paling lama (seperti buku kartu stok).
    // Semua barang: yang terbaru di atas.
    public function entries(?int $idBarang): array
    {
        if ($idBarang === null) {
            return DB::select('SELECT * FROM v_kartu_stok ORDER BY created_at DESC, idkartu_stok DESC');
        }

        return DB::select(
            'SELECT * FROM v_kartu_stok WHERE idbarang = ? ORDER BY created_at, idkartu_stok',
            [$idBarang]
        );
    }

    public function stokSekarang(int $idBarang): ?object
    {
        $rows = DB::select('SELECT nama, nama_satuan, stok FROM v_stok_barang WHERE idbarang = ?', [$idBarang]);

        return $rows[0] ?? null;
    }
}
