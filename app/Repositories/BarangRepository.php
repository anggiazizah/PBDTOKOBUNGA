<?php
namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class BarangRepository extends MasterRepository
{
    protected string $table      = 'barang';
    protected string $view       = 'v_barang';
    protected string $primaryKey = 'idbarang';
    protected array $fields      = ['jenis', 'nama', 'idsatuan', 'status', 'harga'];

    // isi dropdown satuan: hanya yang aktif
    public function activeUnits(): array
    {
        return DB::select('SELECT * FROM v_satuan_aktif ORDER BY nama_satuan');
    }
}
