<?php
namespace App\Http\Controllers;

use App\Repositories\VendorRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class VendorController extends Controller
{
    private const ENTITY = 'Vendor';

    public function index(Request $request, VendorRepository $repository)
    {
        $judul = 'Vendor';
        $edit  = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form  = $request->has('tambah') || $edit !== null;
        $rows  = $repository->all();

        return view('vendor', compact('judul', 'edit', 'form', 'rows'));
    }

    public function aksi(Request $request, VendorRepository $repository)
    {
        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id     = (int) $request->input('idvendor', 0);
                $nama   = trim((string) $request->input('nama_vendor', ''));
                $hukum  = (string) $request->input('badan_hukum', '');
                $status = (string) $request->input('status', '');

                if ($nama === '') {
                    throw new \RuntimeException('Nama vendor wajib diisi.');
                }
                if (! in_array($hukum, ['Y', 'N'], true) || ! in_array($status, ['A', 'I'], true)) {
                    throw new \RuntimeException('Badan hukum atau status tidak valid.');
                }

                $repository->save($id, [
                    'nama_vendor' => $nama,
                    'badan_hukum' => $hukum,
                    'status'      => $status,
                ]);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'hapus') {
                $repository->delete((int) $request->input('idvendor', 0));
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

        return redirect('vendor');
    }
}
