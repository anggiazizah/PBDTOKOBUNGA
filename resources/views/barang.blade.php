@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($form)
    <div class="card">
        <form method="post" action="{{ url('barang') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="idbarang" value="{{ $edit->idbarang ?? 0 }}">

            <label for="nama">Nama barang</label>
            <input id="nama" name="nama" maxlength="45" required value="{{ $edit->nama ?? '' }}">

            <label for="jenis">Jenis</label>
            <select id="jenis" name="jenis">
                @if (isset($edit->jenis) && !isset($JENIS[$edit->jenis]))
                    <option value="{{ $edit->jenis }}" selected>Jenis lama ({{ $edit->jenis }})</option>
                @endif
                @foreach ($JENIS as $key => $label)
                    <option value="{{ $key }}" @selected(($edit->jenis ?? 'P') === $key)>{{ $label }}</option>
                @endforeach
            </select>

            <label for="idsatuan">Satuan</label>
            <select id="idsatuan" name="idsatuan" required>
                @foreach ($satuan as $unit)
                    <option value="{{ $unit->idsatuan }}" @selected(($edit->idsatuan ?? 0) == $unit->idsatuan)>
                        {{ $unit->nama_satuan }}
                    </option>
                @endforeach
            </select>

            <label for="harga">Harga acuan beli (Rp)</label>
            <input id="harga" name="harga" type="number" min="0" step="1" required
                   value="{{ $edit->harga ?? '' }}">

            <label for="status">Status</label>
            <select id="status" name="status">
                <option value="1" @selected(($edit->status ?? 1) == 1)>Aktif</option>
                <option value="0" @selected(($edit->status ?? 1) == 0)>Nonaktif</option>
            </select>

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('barang') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('barang') }}?tambah=1">+ Tambah barang</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('barang') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
        @csrf
        <input type="hidden" name="aksi" value="hapus_massal">
        <span id="jml-terpilih">0</span> data dipilih
        <button class="btn merah" type="submit">Hapus Terpilih</button>
    </form>
</div>

<div class="tabel-scroll">
    <table>
        <thead>
            <tr>
                <th class="cb"><input type="checkbox" class="cb-semua" id="cb-semua"></th>
                <th>ID</th>
                <th>Nama</th>
                <th>Jenis</th>
                <th>Satuan</th>
                <th>Harga</th>
                <th>Status</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        <input type="checkbox" class="cb-row" name="ids[]" form="form-massal" value="{{ $row->idbarang }}">
                    </td>
                    <td>{{ $row->idbarang }}</td>
                    <td>{{ $row->nama }}</td>
                    <td>{{ $JENIS[$row->jenis] ?? 'Jenis lama (' . $row->jenis . ')' }}</td>
                    <td>{{ $row->nama_satuan }}</td>
                    <td>Rp {{ number_format($row->harga, 0, ',', '.') }}</td>
                    <td>
                        <span class="badge {{ $row->status ? 'on' : '' }}">
                            {{ $row->status ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    <td class="aksi">
                        <a class="btn abu" href="{{ url('barang') }}?edit={{ $row->idbarang }}">Ubah</a>
                        <form method="post" action="{{ url('barang') }}" onsubmit="return confirm('Hapus barang ini?')">
                            @csrf
                            <input type="hidden" name="aksi" value="hapus">
                            <input type="hidden" name="idbarang" value="{{ $row->idbarang }}">
                            <button class="btn merah">Hapus</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
</div>

<script>
(function () {
    const cbSemua = document.getElementById('cb-semua');
    const toolbar = document.getElementById('toolbar-massal');
    const jmlEl   = document.getElementById('jml-terpilih');
    const cbRows  = () => document.querySelectorAll('.cb-row');

    function perbarui() {
        const checked = [...cbRows()].filter(c => c.checked);
        jmlEl.textContent = checked.length;
        toolbar.classList.toggle('aktif', checked.length > 0);
        cbSemua.indeterminate = checked.length > 0 && checked.length < cbRows().length;
        cbSemua.checked = checked.length > 0 && checked.length === cbRows().length;
    }

    cbSemua.addEventListener('change', function () {
        cbRows().forEach(c => c.checked = this.checked);
        perbarui();
    });

    document.querySelectorAll('.cb-row').forEach(c =>
        c.addEventListener('change', perbarui)
    );
})();

function konfirmasiMassal() {
    const n = document.querySelectorAll('.cb-row:checked').length;
    return n > 0 && confirm(n + ' barang akan dihapus. Lanjutkan?');
}
</script>
@endsection