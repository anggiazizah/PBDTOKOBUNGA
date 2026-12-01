<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class UserRepository extends MasterRepository
{
    protected string $table      = 'user';
    protected string $view       = 'v_user_role';
    protected string $primaryKey = 'iduser';
    protected array $fields      = ['username', 'password', 'idrole'];

    // find() sengaja memilih kolom satu per satu; v_user_role pun tidak membawa hash password.
    public function find(int $id): ?object
    {
        $rows = DB::select(
            'SELECT iduser, username, idrole FROM v_user_role WHERE iduser = ?',
            [$id]
        );

        return $rows[0] ?? null;
    }

    public function roles(): array
    {
        return DB::select('SELECT * FROM v_role ORDER BY nama_role');
    }

    // Password kosong saat ubah = password lama tidak diganti.
    public function saveUser(int $id, string $username, string $password, int $roleId): void
    {
        $values = ['username' => $username, 'idrole' => $roleId];

        if ($password !== '') {
            $values['password'] = password_hash($password, PASSWORD_BCRYPT);
        }

        $this->save($id, $values);
    }

    // Status: 1 = aktif, 0 = nonaktif, 2 = dihapus (disembunyikan, baris tetap ada).
    public function setStatus(int $id, int $status): void
    {
        DB::update('UPDATE user SET status = ? WHERE iduser = ?', [$status, $id]);
    }

    public function setStatusMany(array $ids, int $status): int
    {
        if ($ids === []) {
            return 0;
        }

        $ids   = array_values(array_map('intval', $ids));
        $tanda = implode(', ', array_fill(0, count($ids), '?'));

        return DB::update("UPDATE user SET status = ? WHERE iduser IN ($tanda)", [$status, ...$ids]);
    }

    // "Hapus" = sembunyikan (status 2), bukan DELETE, supaya riwayat transaksi tetap utuh.
    // Hanya user nonaktif yang boleh dihapus.
    public function delete(int $id): void
    {
        $n = DB::update('UPDATE user SET status = 2 WHERE iduser = ? AND status = 0', [$id]);

        if ($n === 0) {
            throw new \RuntimeException('User harus dinonaktifkan dulu sebelum dihapus.');
        }
    }
}
