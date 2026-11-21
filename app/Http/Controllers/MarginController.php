<?php

namespace App\Http\Controllers;

use App\Repositories\MarginRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class MarginController extends Controller
{
    private const ENTITY = 'Margin';

    public function index(Request $request, MarginRepository $repository)
    {
        $judul = 'Margin Penjualan';
        $edit  = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form  = $request->has('tambah') || $edit !== null;
        $rows  = $repository->all();

        return view('margin', compact('judul', 'edit', 'form', 'rows'));
    }

    public function aksi(Request $request, MarginRepository $repository)
    {
        $userId = (int) session('user.iduser', 0);

        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id     = (int) $request->input('idmargin_penjualan', 0);
                $persen = filter_var($request->input('persen', ''), FILTER_VALIDATE_FLOAT);

                if ($persen === false || $persen < 0 || $persen > 100) {
                    throw new \RuntimeException('Persen harus antara 0 dan 100.');
                }

                $repository->saveMargin($id, (float) $persen, $userId);
                session()->flash('ok', $id > 0
                    ? 'Margin diperbarui.'
                    : 'Margin ditambahkan (nonaktif). Klik "Aktifkan" bila ingin dipakai.');
            } elseif ($aksi === 'aktifkan') {
                $repository->activate((int) $request->input('idmargin_penjualan', 0), $userId);
                session()->flash('ok', 'Margin aktif diganti.');
            } elseif ($aksi === 'hapus') {
                $repository->deleteInactive((int) $request->input('idmargin_penjualan', 0));
                session()->flash('ok', 'Margin dihapus.');
            } elseif ($aksi === 'hapus_massal') {
                $jumlah = $repository->deleteManyInactive((array) $request->input('ids', []));
                session()->flash('ok', $jumlah . ' Margin dihapus (hanya yang nonaktif).');
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, self::ENTITY));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('margin');
    }
}
