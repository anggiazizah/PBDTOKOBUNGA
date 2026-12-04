<?php
namespace App\Support;

use Illuminate\Database\QueryException;
use Illuminate\Support\Facades\Log;

class DbError
{
    public static function pesan(QueryException $e, string $entity): string
    {
        $kode = $e->errorInfo[1] ?? 0;

        return match (true) {
            $kode == 1451                  => "$entity tidak bisa dihapus karena masih dipakai data lain.",
            $kode == 1452                  => 'Data yang dipilih tidak valid atau sudah dihapus.',
            $kode == 1062                  => 'Data duplikat: nilai tersebut sudah ada.',
            $kode == 1644                  => (string) ($e->errorInfo[2] ?? 'Aturan database dilanggar.'),
            $kode == 1264                  => 'Nilai transaksi terlalu besar.',
            $kode == 3819 && str_contains((string) ($e->errorInfo[2] ?? ''), 'chk_stock')
                                           => 'Stok tidak cukup. Muat ulang halaman.',
            $kode == 3819 || $kode == 4025 => 'Data melanggar aturan validasi (CHECK).',
            default                        => self::tidakDikenal($e),
        };
    }

    private static function tidakDikenal(QueryException $e): string
    {
        // detail asli hanya masuk log (storage/logs/laravel.log), tidak ke layar
        Log::error('Kesalahan database tidak dikenal', [
            'kode'  => $e->errorInfo[1] ?? null,
            'pesan' => $e->getMessage(),
        ]);

        return 'Terjadi kesalahan pada database. Silakan coba lagi.';
    }
}