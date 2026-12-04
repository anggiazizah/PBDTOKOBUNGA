@extends('layouts.app')

@section('judul', $judul)

@section('content')
<div class="card">
    Harga sudah termasuk margin
    <strong>{{ $margin !== null ? $persen . '%' : 'belum ada' }}</strong>.
    PPN <strong>11%</strong> ditambahkan saat checkout.
</div>

@if ($margin === null)
    <div class="flash err">
        Belum ada margin aktif, belanja belum bisa dilakukan. Hubungi admin.
    </div>
@endif

<form method="post" action="{{ url('belanja') }}" id="form-belanja">
    @csrf
    <div class="tabel-scroll">
        <table>
            <thead>
                <tr>
                    <th>Nama</th>
                    <th>Jenis</th>
                    <th>Satuan</th>
                    <th>Harga</th>
                    <th>Stok</th>
                    <th>Jumlah</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($rows as $row)
                    <tr>
                        <td>{{ $row->nama }}</td>
                        <td>{{ $JENIS[$row->jenis] ?? $row->jenis }}</td>
                        <td>{{ $row->nama_satuan }}</td>
                        <td>Rp {{ number_format((int) $row->harga, 0, ',', '.') }}</td>
                        <td>
                            @if ((int) $row->stok > 0)
                                {{ (int) $row->stok }}
                            @else
                                <span class="badge">Habis</span>
                            @endif
                        </td>
                        <td>
                            <input class="qty" type="number" name="jumlah[{{ (int) $row->idbarang }}]"
                                   min="0" max="{{ (int) $row->stok }}" value="0"
                                   @disabled((int) $row->stok < 1)>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="6">Belum ada barang yang dijual.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <p>
    <button class="btn" id="btn-beli" @disabled($margin === null)>Beli</button>
    </p>
</form>

<script>
(function () {
    const form = document.getElementById('form-belanja');
    const btn  = document.getElementById('btn-beli');
    const bolehBeli = !btn.disabled;   // false kalau belum ada margin aktif

    form.addEventListener('submit', function (e) {
        if (btn.disabled) {            // klik kedua dibuang
            e.preventDefault();
            return;
        }
        btn.disabled = true;
        btn.textContent = 'Memproses...';
    });

    // kalau user menekan tombol Back, jangan biarkan tombol macet
    window.addEventListener('pageshow', function () {
        if (bolehBeli) {
            btn.disabled = false;
            btn.textContent = 'Beli';
        }
    });
})();
</script>
@endsection