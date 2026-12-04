@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($detail !== null)
    <div class="card">
        <p>
            Tanggal: <strong>{{ $detail->created_at }}</strong><br>
            Dicatat oleh: <strong>{{ $detail->username }}</strong><br>
            Margin: <strong>{{ (float) $detail->persen }}%</strong>
        </p>

        <div class="tabel-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Barang</th>
                        <th>Harga</th>
                        <th>Jumlah</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $item)
                        <tr>
                            <td>{{ $item->nama }}</td>
                            <td>Rp {{ number_format((int) $item->harga_satuan, 0, ',', '.') }}</td>
                            <td>{{ (int) $item->jumlah }}</td>
                            <td>Rp {{ number_format((int) $item->subtotal, 0, ',', '.') }}</td>
                        </tr>
                    @endforeach
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3" class="kanan-teks">Subtotal</td>
                        <td>Rp {{ number_format((int) $detail->subtotal_nilai, 0, ',', '.') }}</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="kanan-teks">PPN 11%</td>
                        <td>Rp {{ number_format((int) $detail->ppn, 0, ',', '.') }}</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="kanan-teks"><strong>Total</strong></td>
                        <td><strong>Rp {{ number_format((int) $detail->total_nilai, 0, ',', '.') }}</strong></td>
                    </tr>
                </tfoot>
            </table>
        </div>

        <p><a class="btn abu" href="{{ url('riwayat') }}">Kembali</a></p>
    </div>
@else
    <div class="tabel-scroll">
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Tanggal</th>
                    @if ($semua) <th>Nama Pembeli</th> @endif
                    <th>Total</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                @forelse ($rows as $row)
                    <tr>
                        <td>#{{ (int) $row->idpenjualan }}</td>
                        <td>{{ $row->created_at }}</td>
                        @if ($semua) <td>{{ $row->username }}</td> @endif
                        <td>Rp {{ number_format((int) $row->total_nilai, 0, ',', '.') }}</td>
                        <td class="aksi">
                            <a class="btn abu" href="{{ url('riwayat') }}?id={{ (int) $row->idpenjualan }}">Lihat nota</a>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="{{ $semua ? 5 : 4 }}">Belum ada transaksi.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
@endif
@endsection