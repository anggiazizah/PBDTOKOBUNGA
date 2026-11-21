<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\BarangController;
use App\Http\Controllers\BelanjaController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\KartuStokController;
use App\Http\Controllers\MarginController;
use App\Http\Controllers\PenerimaanController;
use App\Http\Controllers\PengadaanController;
use App\Http\Controllers\RiwayatController;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\SatuanController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\VendorController;
use Illuminate\Support\Facades\Route;

Route::get('/login', [AuthController::class, 'form']);
Route::post('/login', [AuthController::class, 'login']);

Route::get('/register', [AuthController::class, 'formRegister']);
Route::post('/register', [AuthController::class, 'register']);


Route::middleware('login')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/', [DashboardController::class, 'index']);

    Route::middleware('role:Admin,Gudang')->group(function () {
    Route::get('/vendor', [VendorController::class, 'index']);
    Route::post('/vendor', [VendorController::class, 'aksi']);
    Route::get('/barang', [BarangController::class, 'index']);
    Route::post('/barang', [BarangController::class, 'aksi']);
    Route::get('/pengadaan', [PengadaanController::class, 'index']);
    Route::post('/pengadaan', [PengadaanController::class, 'aksi']);
    Route::get('/penerimaan', [PenerimaanController::class, 'index']);
    Route::post('/penerimaan', [PenerimaanController::class, 'terima']);
    Route::get('/kartu-stok', [KartuStokController::class, 'index'])
    ->middleware('role:Admin,Gudang,Owner');


});

    Route::middleware('role:Admin')->group(function () {
    Route::get('/satuan', [SatuanController::class, 'index']);
    Route::post('/satuan', [SatuanController::class, 'aksi']);
    Route::get('/role', [RoleController::class, 'index']);
    Route::post('/role', [RoleController::class, 'aksi']);
    Route::get('/user', [UserController::class, 'index']);
    Route::post('/user', [UserController::class, 'aksi']);

});

    Route::middleware('role:Admin,Owner')->group(function () {
    Route::get('/margin', [MarginController::class, 'index']);
    Route::post('/margin', [MarginController::class, 'aksi']);
});

Route::middleware('role:Pembeli,Kasir')->group(function () {
    Route::get('/belanja', [BelanjaController::class, 'index']);
    Route::post('/belanja', [BelanjaController::class, 'checkout']);
});

Route::get('/riwayat', [RiwayatController::class, 'index'])
    ->middleware('role:Pembeli,Kasir,Owner,Admin');


});
