<?php

namespace App\Http\Controllers;

use App\Repositories\ProcurementRepository;
use App\Support\DbError;
use App\Support\Jumlah;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class PenerimaanController extends Controller
{
    public function index(Request $request, ProcurementRepository $repository)
    {
        $receipt = null;
        $order   = null;
        $items   = [];

        if ($request->has('id')) {
            $receipt = $repository->receipt((int) $request->query('id'));

            if ($receipt === null) {
                session()->flash('err', 'Penerimaan tidak ditemukan.');

                return redirect('penerimaan');
            }

            $items = $repository->receiptItems((int) $receipt->idpenerimaan);
        } elseif ($request->has('pengadaan')) {
            $order = $repository->order((int) $request->query('pengadaan'));

            if ($order === null || $order->status !== 'P') {
                session()->flash('err', 'Pengadaan tidak ditemukan atau sudah tidak menunggu barang.');

                return redirect('penerimaan');
            }

            $items = $repository->orderItems((int) $order->idpengadaan);
        }

        $daftar = $receipt === null && $order === null;
        $judul  = $receipt !== null
            ? 'Penerimaan #' . $receipt->idpenerimaan
            : ($order !== null ? 'Terima barang - Pengadaan #' . $order->idpengadaan : 'Penerimaan');
        $menunggu = $daftar ? $repository->orders('P') : [];
        $riwayat  = $daftar ? $repository->receipts() : [];

        return view('penerimaan', compact('judul', 'receipt', 'order', 'items', 'menunggu', 'riwayat'));
    }

    public function terima(Request $request, ProcurementRepository $repository)
    {
        $idPesan = (int) $request->input('idpengadaan', 0);

        try {
            $idTerima = $repository->receive(
                (int) session('user.iduser', 0),
                $idPesan,
                Jumlah::baca($request->input('jumlah', []))
            );
            session()->flash('ok', "Penerimaan #$idTerima dicatat. Stok barang sudah bertambah.");

            return redirect('penerimaan?id=' . $idTerima);
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, 'Penerimaan'));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('penerimaan?pengadaan=' . $idPesan);
    }
}
