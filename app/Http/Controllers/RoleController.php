<?php
namespace App\Http\Controllers;

use App\Repositories\RoleRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class RoleController extends Controller
{
    private const ENTITY = 'Role';
    private const INTI   = ['Admin', 'Pembeli'];   // role yang dipakai sistem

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

                // BARU: role inti tidak boleh diganti namanya
                if ($id > 0) {
                    $lama = $repository->find($id);
                    if ($lama && in_array($lama->nama_role, self::INTI, true) && $lama->nama_role !== $nama) {
                        throw new \RuntimeException("Role {$lama->nama_role} dipakai sistem dan tidak boleh diganti namanya.");
                    }
                }

                $repository->save($id, ['nama_role' => $nama]);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'hapus') {
                $id = (int) $request->input('idrole', 0);
                $this->tolakJikaInti([$id], $repository);          // BARU
                $repository->delete($id);
                session()->flash('ok', self::ENTITY . ' dihapus.');
            } elseif ($aksi === 'hapus_massal') {
                $ids = (array) $request->input('ids', []);
                $this->tolakJikaInti($ids, $repository);           // BARU
                $jumlah = $repository->deleteMany($ids);
                session()->flash('ok', $jumlah . ' ' . self::ENTITY . ' dihapus.');
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, self::ENTITY));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('role');
    }

    private function tolakJikaInti(array $ids, RoleRepository $repository): void
    {
        $ids = array_map('intval', $ids);

        foreach ($repository->all() as $r) {
            if (in_array((int) $r->idrole, $ids, true) && in_array($r->nama_role, self::INTI, true)) {
                throw new \RuntimeException("Role {$r->nama_role} dipakai sistem dan tidak boleh dihapus.");
            }
        }
    }
}
