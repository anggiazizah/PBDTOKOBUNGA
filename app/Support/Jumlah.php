<?php

namespace App\Support;

class Jumlah
{
    public static function baca(mixed $input): array
    {
        $hasil = [];

        foreach ((array) $input as $id => $qty) {
            if (trim((string) $qty) === '') {
                continue;
            }
            $qty = filter_var($qty, FILTER_VALIDATE_INT);
            if ($qty === false || $qty < 0 || $qty > 100000) {
                throw new \RuntimeException('Jumlah harus bilangan bulat 0 sampai 100.000.');
            }
            if ($qty > 0) {
                $hasil[(int) $id] = $qty;
            }
        }

        return $hasil;
    }
}
