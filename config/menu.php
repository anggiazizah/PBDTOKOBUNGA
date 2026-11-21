<?php

return [
    'belanja'    => ['Belanja', ['Pembeli', 'Kasir']],
    'riwayat'    => ['Riwayat', ['Pembeli', 'Kasir', 'Owner', 'Admin']],
    'satuan'     => ['Satuan', ['Admin']],
    'role'       => ['Role', ['Admin']],
    'user'       => ['User', ['Admin']],
    'vendor'     => ['Vendor', ['Admin', 'Gudang']],
    'barang'     => ['Barang', ['Admin', 'Gudang']],
    'pengadaan'  => ['Pengadaan', ['Admin', 'Gudang']],
    'penerimaan' => ['Penerimaan', ['Admin', 'Gudang']],
    'kartu-stok' => ['Kartu Stok', ['Admin', 'Gudang', 'Owner']],
    'margin'     => ['Margin Penjualan', ['Admin', 'Owner']],
];
