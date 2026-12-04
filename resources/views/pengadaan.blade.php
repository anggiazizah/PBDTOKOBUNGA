@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($detail !== null)
    <div class="card">
        <p>
            Tanggal: <strong>{{ $detail->tanggal }}</strong><br>
            Vendor: <strong>{{ $detail->nama_vendor }}</strong><br>
            Dicatat oleh: <strong>{{ $detail->username }}</strong><br>
            Status:
            <span class="badge {{ $detail->status === 'S' ? 'on' : '' }}">
                {{ $STATUS[$detail->status] ?? $detail->status }}
            </span>
        </p>

        <div class="tabel-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Barang</th>
                        <th>Satuan</th>
                        <th>Harga beli</th>
                        <th>Dipesan</th>
                        <th>Diterima</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $item)
                        <tr>
                            <td>{{ $item->nama }}</td>
                            <td>{{ $item->nama_satuan }}</td>
                            <td>Rp {{ number_format((int) $item->harga_satuan, 0, ',', '.') }}</td>
                            <td>{{ (int) $item->jumlah }}</td>
                            <td>{{ (int) $item->diterima }}</td>
                            <td>Rp {{ number_format((int) $item->sub_total, 0, ',', '.') }}</td>
                        </tr>
                    @endforeach
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="5" class="kanan-teks">Subtotal</td>
                        <td>Rp {{ number_format((int) $detail->subtotal_nilai, 0, ',', '.') }}</td>
                    </tr>
                    <tr>
                        <td colspan="5" class="kanan-teks">PPN 11%</td>
                        <td>Rp {{ number_format((int) $detail->ppn, 0, ',', '.') }}</td>
                    </tr>
                    <tr>
                        <td colspan="5" class="kanan-teks"><strong>Total</strong></td>
                        <td><strong>Rp {{ number_format((int) $detail->total_nilai, 0, ',', '.') }}</strong></td>
                    </tr>
                </tfoot>
            </table>
        </div>

        <p>
            <a class="btn abu" href="{{ url('pengadaan') }}">Kembali</a>
            @if ($detail->status === 'P')
                <a class="btn hijau" href="{{ url('penerimaan') }}?pengadaan={{ (int) $detail->idpengadaan }}">
                    Catat penerimaan
                </a>
            @endif
        </p>

        @if ($detail->status === 'P' && (int) $detail->jml_penerimaan === 0)
            <form method="post" action="{{ url('pengadaan') }}" onsubmit="return confirm('Batalkan pengadaan ini?');">
                @csrf
                <input type="hidden" name="aksi" value="batal">
                <input type="hidden" name="idpengadaan" value="{{ (int) $detail->idpengadaan }}">
                <button class="btn merah">Batalkan pengadaan</button>
            </form>
        @endif
    </div>

@elseif ($form)
    <div class="card">
        Harga beli diambil dari harga acuan di data Barang. PPN 11% dihitung otomatis.
    </div>

    @if (count($vendors) === 0)
        <div class="flash err">Belum ada vendor aktif. Tambahkan vendor dulu di menu Vendor.</div>
    @endif

    <form method="post" action="{{ url('pengadaan') }}">
        @csrf
        <input type="hidden" name="aksi" value="buat">

        <label for="vendor">Vendor</label>
        <select id="vendor" name="vendor" required>
            <option value="">- pilih vendor -</option>
            @foreach ($vendors as $vendor)
                <option value="{{ (int) $vendor->idvendor }}">{{ $vendor->nama_vendor }}</option>
            @endforeach
        </select>

        <div class="tabel-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Nama</th>
                        <th>Jenis</th>
                        <th>Satuan</th>
                        <th>Harga beli</th>
                        <th>Stok</th>
                        <th>Jumlah pesan</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse ($katalog as $row)
                        <tr>
                            <td>{{ $row->nama }}</td>
                            <td>{{ $JENIS[$row->jenis] ?? $row->jenis }}</td>
                            <td>{{ $row->nama_satuan }}</td>
                            <td>Rp {{ number_format((int) $row->harga, 0, ',', '.') }}</td>
                            <td>{{ (int) $row->stok }}</td>
                            <td>
                                <input class="qty" type="number" name="jumlah[{{ (int) $row->idbarang }}]"
                                       min="0" max="100000" value="0">
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="6">Belum ada barang aktif.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <p>
            <button class="btn" @disabled(count($vendors) === 0 || count($katalog) === 0)>Buat pengadaan</button>
            <a class="btn abu" href="{{ url('pengadaan') }}">Batal</a>
        </p>
    </form>

@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('pengadaan') }}?baru=1">+ Buat pengadaan</a>
    </div>

    <div class="tabel-scroll">
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Tanggal</th>
                    <th>Vendor</th>
                    <th>Dicatat oleh</th>
                    <th>Total</th>
                    <th>Status</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                @forelse ($rows as $row)
                    <tr>
                        <td>#{{ (int) $row->idpengadaan }}</td>
                        <td>{{ $row->tanggal }}</td>
                        <td>{{ $row->nama_vendor }}</td>
                        <td>{{ $row->username }}</td>
                        <td>Rp {{ number_format((int) $row->total_nilai, 0, ',', '.') }}</td>
                        <td>
                            <span class="badge {{ $row->status === 'S' ? 'on' : '' }}">
                                {{ $STATUS[$row->status] ?? $row->status }}
                            </span>
                        </td>
                        <td class="aksi">
                            <a class="btn abu" href="{{ url('pengadaan') }}?id={{ (int) $row->idpengadaan }}">Lihat</a>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="7">Belum ada pengadaan.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
@endif
@endsection