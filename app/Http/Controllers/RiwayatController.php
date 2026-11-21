<?php

namespace App\Http\Controllers;

use App\Repositories\ShopRepository;
use Illuminate\Http\Request;

class RiwayatController extends Controller
{
    // Role ini hanya boleh melihat transaksinya sendiri; Kasir, Admin, dan Owner melihat semua.
    private const OWN_ONLY = ['Pembeli'];

    public function index(Request $request, ShopRepository $repository)
    {
        $userId  = (int) session('user.iduser', 0);
        $ownOnly = in_array(session('user.role'), self::OWN_ONLY, true);

        $detail = null;
        $items  = [];

        if ($request->has('id')) {
            $detail = $repository->sale((int) $request->query('id'));

            if ($detail === null || ($ownOnly && (int) $detail->iduser !== $userId)) {
                session()->flash('err', 'Transaksi tidak ditemukan.');

                return redirect('riwayat');
            }

            $items = $repository->saleItems((int) $detail->idpenjualan);
        }

        $judul = $detail !== null ? 'Nota #' . $detail->idpenjualan : 'Riwayat Transaksi';
        $rows  = $detail === null ? $repository->sales($ownOnly ? $userId : null) : [];
        $semua = !$ownOnly;

        return view('riwayat', compact('judul', 'detail', 'items', 'rows', 'semua'));
    }
}
