@extends('layouts.app')

@section('judul', $judul)

@section('content')
<form method="get" action="{{ url('kartu-stok') }}" class="bar">
    <span>
        <label for="barang">Barang</label>
        <select id="barang" name="barang" onchange="this.form.submit()">
            <option value="">- semua barang -</option>
            @foreach ($barang as $b)
                <option value="{{ (int) $b->idbarang }}" @selected($idBarang === (int) $b->idbarang)>
                    {{ $b->nama }}
                </option>
            @endforeach
        </select>
    </span>
    @if ($idBarang !== null)
        <a class="btn abu" href="{{ url('kartu-stok') }}">Tampilkan semua</a>
    @endif
</form>

@if ($stok !== null)
    <div class="card">
        Stok sekarang <strong>{{ $stok->nama }}</strong>:
        <strong>{{ (int) $stok->stok }}</strong> {{ $stok->nama_satuan }}
    </div>
@endif

<div class="tabel-scroll">
    <table>
        <thead>
            <tr>
                <th>Tanggal</th>
                @if ($idBarang === null) <th>Barang</th> @endif
                <th>Transaksi</th>
                <th>Masuk</th>
                <th>Keluar</th>
                <th>Stok</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($rows as $row)
                <tr>
                    <td>{{ $row->created_at }}</td>
                    @if ($idBarang === null) <td>{{ $row->nama }}</td> @endif
                    <td>{{ $row->ket_jenis }} #{{ (int) $row->idtransaksi }}</td>
                    <td>{{ (int) $row->masuk > 0 ? (int) $row->masuk : '-' }}</td>
                    <td>{{ (int) $row->keluar > 0 ? (int) $row->keluar : '-' }}</td>
                    <td><strong>{{ (int) $row->stock }}</strong></td>
                </tr>
            @empty
                <tr><td colspan="{{ $idBarang === null ? 6 : 5 }}">Belum ada pergerakan stok.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection