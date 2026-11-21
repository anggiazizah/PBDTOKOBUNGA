<?php
namespace App\Support;

use Illuminate\Database\QueryException;

class DbError
{
    public static function pesan(QueryException $e, string $entity): string
    {
        $kode = $e->errorInfo[1] ?? 0;

        return match (true) {
            $kode == 1451                  => "$entity tidak bisa dihapus karena masih dipakai data lain.",
            $kode == 1062                  => 'Data duplikat: nilai tersebut sudah ada.',
            $kode == 1644                  => (string) ($e->errorInfo[2] ?? 'Aturan database dilanggar.'),
            $kode == 1264                  => 'Nilai transaksi terlalu besar.',
            $kode == 3819 || $kode == 4025 => 'Data melanggar aturan validasi (CHECK).',
            default                        => 'Kesalahan database: ' . ($e->errorInfo[2] ?? $e->getMessage()),
        };
    }
}
