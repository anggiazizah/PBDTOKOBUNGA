<?php

namespace App\Http\Controllers;

use App\Repositories\UserRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class UserController extends Controller
{
    private const ENTITY = 'User';

    public function index(Request $request, UserRepository $repository)
    {
        $judul = 'User';
        $edit  = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form  = $request->has('tambah') || $edit !== null;
        $rows  = $repository->all();
        $roles = $repository->roles();

        return view('user', compact('judul', 'edit', 'form', 'rows', 'roles'));
    }

    public function aksi(Request $request, UserRepository $repository)
    {
        $saya = (int) session('user.iduser', 0);

        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id       = (int) $request->input('iduser', 0);
                $username = trim((string) $request->input('username', ''));
                $roleId   = (int) $request->input('idrole', 0);
                $password = (string) $request->input('password', '');

                if ($username === '' || $roleId <= 0) {
                    throw new \RuntimeException('Username dan role wajib diisi.');
                }
                if (strlen($password) > 72) {
                    throw new \RuntimeException('Password maksimal 72 karakter.');
                }

                // Admin tidak boleh mengubah role akunnya sendiri
                if ($id > 0 && $id === $saya) {
                    $sekarang = $repository->find($id);
                    if ($sekarang && (int) $sekarang->idrole !== $roleId) {
                        throw new \RuntimeException('Tidak bisa mengubah role akun yang sedang dipakai.');
                    }
                }

                $repository->saveUser($id, $username, $password, $roleId);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'nonaktif' || $aksi === 'aktif') {
                $id = (int) $request->input('iduser', 0);
                if ($aksi === 'nonaktif' && $id === $saya) {
                    throw new \RuntimeException('Tidak bisa menonaktifkan akun yang sedang dipakai.');
                }
                $repository->setStatus($id, $aksi === 'aktif' ? 1 : 0);
                session()->flash('ok', self::ENTITY . ($aksi === 'aktif' ? ' diaktifkan.' : ' dinonaktifkan.'));
            } elseif ($aksi === 'nonaktif_massal') {
                // akun yang sedang dipakai tidak ikut dinonaktifkan
                $ids    = array_filter((array) $request->input('ids', []), fn ($i) => (int) $i !== $saya);
                $jumlah = $repository->setStatusMany($ids, 0);
                session()->flash('ok', $jumlah . ' ' . self::ENTITY . ' dinonaktifkan.');
            } elseif ($aksi === 'hapus') {
                $id = (int) $request->input('iduser', 0);
                if ($id === $saya) {
                    throw new \RuntimeException('Tidak bisa menghapus akun yang sedang dipakai.');
                }
                $repository->delete($id);
                session()->flash('ok', self::ENTITY . ' dihapus.');
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, self::ENTITY));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('user');
    }
}
