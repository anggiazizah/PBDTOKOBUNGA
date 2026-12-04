@extends('layouts.app')

@section('judul', $judul)

@section('content')
<div class="card">
    Margin penjualan aktif:
    <strong>{{ $margin_aktif !== null ? (float) $margin_aktif . '%' : 'belum ada' }}</strong>
    · PPN: <strong>11%</strong>
</div>

<div class="tabel-scroll">
    <table>
        <thead>
            <tr><th>Data master</th><th>Jumlah</th></tr>
        </thead>
        <tbody>
            @foreach ($hitung as $nama => $jumlah)
                <tr>
                    <td>{{ $nama }}</td>
                    <td>{{ $jumlah }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection