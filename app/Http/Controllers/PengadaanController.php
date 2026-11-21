<?php

namespace App\Http\Controllers;

use App\Repositories\ProcurementRepository;
use App\Support\DbError;
use App\Support\Jumlah;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class PengadaanController extends Controller
{
    public const STATUS = ['P' => 'Menunggu barang', 'S' => 'Selesai', 'B' => 'Dibatalkan'];

    public function index(Request $request, ProcurementRepository $repository)
    {
        $detail = null;
        $items  = [];

        if ($request->has('id')) {
            $detail = $repository->order((int) $request->query('id'));

            if ($detail === null) {
                session()->flash('err', 'Pengadaan tidak ditemukan.');

                return redirect('pengadaan');
            }

            $items = $repository->orderItems((int) $detail->idpengadaan);
        }

        $form    = $detail === null && $request->has('baru');
        $judul   = $detail !== null ? 'Pengadaan #' . $detail->idpengadaan : 'Pengadaan';
        $vendors = $form ? $repository->activeVendors() : [];
        $katalog = $form ? $repository->catalog() : [];
        $rows    = $detail === null && !$form ? $repository->orders() : [];
        $JENIS   = BarangController::JENIS;
        $STATUS  = self::STATUS;

        return view('pengadaan', compact(
            'judul', 'detail', 'items', 'form', 'vendors', 'katalog', 'rows', 'JENIS', 'STATUS'
        ));
    }

    public function aksi(Request $request, ProcurementRepository $repository)
    {
        $aksi = (string) $request->input('aksi');

        try {
            if ($aksi === 'buat') {
                $idPesan = $repository->createOrder(
                    (int) session('user.iduser', 0),
                    (int) $request->input('vendor', 0),
                    Jumlah::baca($request->input('jumlah', []))
                );
                session()->flash('ok', "Pengadaan #$idPesan dibuat. Stok bertambah setelah barang dicatat di menu Penerimaan.");

                return redirect('pengadaan?id=' . $idPesan);
            }

            if ($aksi === 'batal') {
                $idPesan = (int) $request->input('idpengadaan', 0);
                $repository->cancelOrder($idPesan);
                session()->flash('ok', "Pengadaan #$idPesan dibatalkan.");

                return redirect('pengadaan?id=' . $idPesan);
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, 'Pengadaan'));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect($aksi === 'buat' ? 'pengadaan?baru=1' : 'pengadaan');
    }
}
