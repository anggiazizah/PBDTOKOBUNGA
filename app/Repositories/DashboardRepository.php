<?php
namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class DashboardRepository
{
    public function counts(): array
    {
        $row = DB::select('SELECT * FROM v_dashboard')[0];

        return [
            'Satuan' => (int) $row->jml_satuan,
            'Role'   => (int) $row->jml_role,
            'User'   => (int) $row->jml_user,
            'Vendor' => (int) $row->jml_vendor,
            'Barang' => (int) $row->jml_barang,
            'Margin' => (int) $row->jml_margin,
        ];
    }

    public function activeMargin(): ?string
    {
        $rows = DB::select('SELECT * FROM v_margin_aktif');

        return $rows ? (string) $rows[0]->persen : null;
    }
}
