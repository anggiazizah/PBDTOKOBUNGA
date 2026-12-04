@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($form)
    <div class="card">
        <form method="post" action="{{ url('satuan') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="idsatuan" value="{{ $edit->idsatuan ?? 0 }}">

            <label for="nama_satuan">Nama satuan</label>
            <input id="nama_satuan" name="nama_satuan" maxlength="45" required
                   value="{{ $edit->nama_satuan ?? '' }}">

            <label for="status">Status</label>
            <select id="status" name="status">
                <option value="1" @selected(($edit->status ?? 1) == 1)>Aktif</option>
                <option value="0" @selected(($edit->status ?? 1) == 0)>Nonaktif</option>
            </select>

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('satuan') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('satuan') }}?tambah=1">+ Tambah satuan</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('satuan') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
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
                <th>Nama satuan</th>
                <th>Status</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        <input type="checkbox" class="cb-row" name="ids[]" form="form-massal" value="{{ $row->idsatuan }}">
                    </td>
                    <td>{{ $row->idsatuan }}</td>
                    <td>{{ $row->nama_satuan }}</td>
                    <td>
                        <span class="badge {{ $row->status ? 'on' : '' }}">
                            {{ $row->status ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    <td class="aksi">
                        <a class="btn abu" href="{{ url('satuan') }}?edit={{ $row->idsatuan }}">Ubah</a>
                        <form method="post" action="{{ url('satuan') }}" onsubmit="return confirm('Hapus satuan ini?')">
                            @csrf
                            <input type="hidden" name="aksi" value="hapus">
                            <input type="hidden" name="idsatuan" value="{{ $row->idsatuan }}">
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
    return n > 0 && confirm(n + ' satuan akan dihapus. Lanjutkan?');
}
</script>
@endsection