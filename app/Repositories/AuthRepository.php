<?php
namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class AuthRepository
{
    public function findLogin(string $username): ?object
    {
        $rows = DB::select('SELECT * FROM v_login WHERE username = ?', [$username]);

        return $rows[0] ?? null;
    }

    public function registerBuyer(string $username, string $password): void
    {
        $roles = DB::select('SELECT * FROM v_role WHERE nama_role = ?', ['Pembeli']);

        if ($roles === []) {
            throw new \RuntimeException('Role Pembeli belum ada. Hubungi admin.');
        }

        DB::insert(
            'INSERT INTO user (username, password, idrole) VALUES (?, ?, ?)',
            [$username, password_hash($password, PASSWORD_BCRYPT), (int) $roles[0]->idrole]
        );
    }

    public function findById(int $id): ?object
    {
        $rows = DB::select(
            'SELECT iduser, username, nama_role FROM v_user_aktif WHERE iduser = ?',
            [$id]
        );

        return $rows[0] ?? null;
    }
}
