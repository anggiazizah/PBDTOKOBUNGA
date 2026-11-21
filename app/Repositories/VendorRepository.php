<?php
namespace App\Repositories;

class VendorRepository extends MasterRepository
{
    protected string $table      = 'vendor';
    protected string $view       = 'v_vendor';
    protected string $primaryKey = 'idvendor';
    protected array $fields      = ['nama_vendor', 'badan_hukum', 'status'];
}
