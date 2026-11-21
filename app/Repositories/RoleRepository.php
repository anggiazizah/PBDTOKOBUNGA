<?php
namespace App\Repositories;

class RoleRepository extends MasterRepository
{
    protected string $table      = 'role';
    protected string $view       = 'v_role';
    protected string $primaryKey = 'idrole';
    protected array $fields      = ['nama_role'];
}
