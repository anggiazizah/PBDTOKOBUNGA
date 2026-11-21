<?php
namespace App\Http\Controllers;

use App\Repositories\SatuanRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class SatuanController extends Controller
{
    private const ENTITY = 'Satuan';

    public function index(Request $request, SatuanRepository $repository)
    {
        $judul = 'Satuan';
        $edit  = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form  = $request->has('tambah') || $edit !== null;
        $rows  = $repository->all();

        return view('satuan', compact('judul', 'edit', 'form', 'rows'));
    }

    public function aksi(Request $request, SatuanRepository $repository)
    {
        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id   = (int) $request->input('idsatuan', 0);
                $nama = trim((string) $request->input('nama_satuan', ''));
                if ($nama === '') {
                    throw new \RuntimeException('Nama satuan wajib diisi.');
                }
                $repository->save($id, [
                    'nama_satuan' => $nama,
                    'status'      => (int) $request->input('status', 1),
                ]);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'hapus') {
                $repository->delete((int) $request->input('idsatuan', 0));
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

        return redirect('satuan');
    }
}
