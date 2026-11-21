<?php

namespace App\Http\Controllers;

use App\Repositories\KartuStokRepository;
use Illuminate\Http\Request;

class KartuStokController extends Controller
{
    public function index(Request $request, KartuStokRepository $repository)
    {
        $idBarang = $request->filled('barang') ? (int) $request->query('barang') : null;

        $judul  = 'Kartu Stok';
        $barang = $repository->barang();
        $rows   = $repository->entries($idBarang);
        $stok   = $idBarang !== null ? $repository->stokSekarang($idBarang) : null;

        return view('kartu-stok', compact('judul', 'barang', 'idBarang', 'rows', 'stok'));
    }
}
