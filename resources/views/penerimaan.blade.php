@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($receipt !== null)
    <div class="card">
        <p>
            Tanggal: <strong>{{ $receipt->created_at }}</strong><br>
            Atas pengadaan:
            <a href="{{ url('pengadaan') }}?id={{ (int) $receipt->idpengadaan }}">#{{ (int) $receipt->idpengadaan }}</a><br>
            Vendor: <strong>{{ $receipt->nama_vendor }}</strong><br>
            Dicatat oleh: <strong>{{ $receipt->username }}</strong>
        </p>

        <div class="tabel-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Barang</th>
                        <th>Satuan</th>
                        <th>Harga beli</th>
                        <th>Jumlah diterima</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $item)
                        <tr>
                            <td>{{ $item->nama }}</td>
                            <td>{{ $item->nama_satuan }}</td>
                            <td>Rp {{ number_format((int) $item->harga_satuan_terima, 0, ',', '.') }}</td>
                            <td>{{ (int) $item->jumlah_terima }}</td>
                            <td>Rp {{ number_format((int) $item->sub_total_terima, 0, ',', '.') }}</td>
                        </tr>
                    @endforeach
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="4" class="kanan-teks"><strong>Nilai barang diterima</strong></td>
                        <td>
                            <strong>Rp {{ number_format(array_sum(array_column($items, 'sub_total_terima')), 0, ',', '.') }}</strong>
                        </td>
                    </tr>
                </tfoot>
            </table>
        </div>

        <p><a class="btn abu" href="{{ url('penerimaan') }}">Kembali</a></p>
    </div>

@elseif ($order !== null)
    <div class="card">
        Vendor: <strong>{{ $order->nama_vendor }}</strong>.
        Isi jumlah barang yang datang sekarang. Boleh sebagian; sisanya bisa dicatat di penerimaan berikutnya.
    </div>

    <form method="post" action="{{ url('penerimaan') }}">
        @csrf
        <input type="hidden" name="aksi" value="terima">
        <input type="hidden" name="idpengadaan" value="{{ (int) $order->idpengadaan }}">

        <div class="tabel-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Barang</th>
                        <th>Satuan</th>
                        <th>Dipesan</th>
                        <th>Sudah diterima</th>
                        <th>Sisa</th>
                        <th>Stok sekarang</th>
                        <th>Diterima sekarang</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $item)
                        @php $sisa = (int) $item->jumlah - (int) $item->diterima; @endphp
                        <tr>
                            <td>{{ $item->nama }}</td>
                            <td>{{ $item->nama_satuan }}</td>
                            <td>{{ (int) $item->jumlah }}</td>
                            <td>{{ (int) $item->diterima }}</td>
                            <td>{{ $sisa }}</td>
                            <td>{{ (int) $item->stok }}</td>
                            <td>
                                <input class="qty" type="number" name="jumlah[{{ (int) $item->idbarang }}]"
                                       min="0" max="{{ $sisa }}" value="0" @disabled($sisa < 1)>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>

        <p>
            <button class="btn hijau">Simpan penerimaan</button>
            <a class="btn abu" href="{{ url('penerimaan') }}">Batal</a>
        </p>
    </form>

@else
    <h2>Menunggu barang</h2>
    <div class="tabel-scroll">
        <table>
            <thead>
                <tr>
                    <th>Pengadaan</th>
                    <th>Tanggal</th>
                    <th>Vendor</th>
                    <th>Total</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                @forelse ($menunggu as $row)
                    <tr>
                        <td>#{{ (int) $row->idpengadaan }}</td>
                        <td>{{ $row->tanggal }}</td>
                        <td>{{ $row->nama_vendor }}</td>
                        <td>Rp {{ number_format((int) $row->total_nilai, 0, ',', '.') }}</td>
                        <td class="aksi">
                            <a class="btn hijau" href="{{ url('penerimaan') }}?pengadaan={{ (int) $row->idpengadaan }}">Terima barang</a>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="5">Tidak ada pengadaan yang menunggu barang.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <h2>Riwayat penerimaan</h2>
    <div class="tabel-scroll">
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Tanggal</th>
                    <th>Pengadaan</th>
                    <th>Vendor</th>
                    <th>Dicatat oleh</th>
                    <th>Nilai</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                @forelse ($riwayat as $row)
                    <tr>
                        <td>#{{ (int) $row->idpenerimaan }}</td>
                        <td>{{ $row->created_at }}</td>
                        <td>#{{ (int) $row->idpengadaan }}</td>
                        <td>{{ $row->nama_vendor }}</td>
                        <td>{{ $row->username }}</td>
                        <td>Rp {{ number_format((int) $row->nilai, 0, ',', '.') }}</td>
                        <td class="aksi">
                            <a class="btn abu" href="{{ url('penerimaan') }}?id={{ (int) $row->idpenerimaan }}">Lihat</a>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="7">Belum ada penerimaan.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
@endif
@endsection