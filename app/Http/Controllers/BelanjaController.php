<?php

namespace App\Http\Controllers;

use App\Repositories\ShopRepository;
use App\Support\DbError;
use App\Support\Jumlah;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class BelanjaController extends Controller
{
    public function index(ShopRepository $repository)
    {
        $judul  = 'Belanja';
        $margin = $repository->activeMargin();
        $persen = $margin === null ? 0.0 : (float) $margin->persen;
        $rows   = $repository->catalog();
        $JENIS  = BarangController::JENIS;

        return view('belanja', compact('judul', 'margin', 'persen', 'rows', 'JENIS'));
    }

    public function checkout(Request $request, ShopRepository $repository)
    {
        try {
            $jumlah = Jumlah::baca($request->input('jumlah', []));
            $idJual = $repository->checkout((int) session('user.iduser', 0), $jumlah);

            session()->flash('ok', "Pembelian berhasil. Nomor transaksi #$idJual.");

            return redirect('riwayat?id=' . $idJual);
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, 'Transaksi'));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('belanja');
    }
}
