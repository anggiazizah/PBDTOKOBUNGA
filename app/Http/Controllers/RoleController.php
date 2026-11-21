<?php
namespace App\Http\Controllers;

use App\Repositories\RoleRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class RoleController extends Controller
{
    private const ENTITY = 'Role';

    public function index(Request $request, RoleRepository $repository)
    {
        $judul = 'Role';
        $edit  = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form  = $request->has('tambah') || $edit !== null;
        $rows  = $repository->all();

        return view('role', compact('judul', 'edit', 'form', 'rows'));
    }

    public function aksi(Request $request, RoleRepository $repository)
    {
        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id   = (int) $request->input('idrole', 0);
                $nama = trim((string) $request->input('nama_role', ''));
                if ($nama === '') {
                    throw new \RuntimeException('Nama role wajib diisi.');
                }
                $repository->save($id, ['nama_role' => $nama]);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'hapus') {
                $repository->delete((int) $request->input('idrole', 0));
                session()->flash('ok', self::ENTITY . ' dihapus.');
            } elseif ($aksi === 'hapus_massal') {
                $jumlah = $repository->deleteMany((array) $request->input('ids', []));
                session()->flash('ok', $jumlah . ' ' . self::ENTITY . ' dihapus.');
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, self::ENTITY));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('role');
    }
}
