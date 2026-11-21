<?php
namespace App\Repositories;

class SatuanRepository extends MasterRepository
{
    protected string $table      = 'satuan';
    protected string $view       = 'v_satuan';
    protected string $primaryKey = 'idsatuan';
    protected array $fields      = ['nama_satuan', 'status'];
}
