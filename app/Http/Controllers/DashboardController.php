<?php

namespace App\Http\Controllers;

use App\Repositories\DashboardRepository;

class DashboardController extends Controller
{
    public function index(DashboardRepository $repository)
    {
        // sama seperti app lama: pembeli dan kasir langsung ke halaman belanja
        if (in_array(session('user.role'), ['Pembeli', 'Kasir'], true)) {
            return redirect('belanja');
        }

        $judul        = 'Beranda';
        $hitung       = $repository->counts();
        $margin_aktif = $repository->activeMargin();

        return view('dashboard', compact('judul', 'hitung', 'margin_aktif'));
    }
}
