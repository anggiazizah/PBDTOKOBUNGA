@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($form)
    <div class="card">
        <form method="post" action="{{ url('vendor') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="idvendor" value="{{ $edit->idvendor ?? 0 }}">

            <label for="nama_vendor">Nama vendor</label>
            <input id="nama_vendor" name="nama_vendor" maxlength="100" required
                   value="{{ $edit->nama_vendor ?? '' }}">

            <label for="badan_hukum">Badan hukum</label>
            <select id="badan_hukum" name="badan_hukum">
                <option value="Y" @selected(($edit->badan_hukum ?? 'Y') === 'Y')>Ya</option>
                <option value="N" @selected(($edit->badan_hukum ?? 'Y') === 'N')>Tidak</option>
            </select>

            <label for="status">Status</label>
            <select id="status" name="status">
                <option value="A" @selected(($edit->status ?? 'A') === 'A')>Aktif</option>
                <option value="I" @selected(($edit->status ?? 'A') === 'I')>Nonaktif</option>
            </select>

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('vendor') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('vendor') }}?tambah=1">+ Tambah vendor</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('vendor') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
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
                <th>Nama vendor</th>
                <th>Badan hukum</th>
                <th>Status</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        <input type="checkbox" class="cb-row" name="ids[]" form="form-massal" value="{{ $row->idvendor }}">
                    </td>
                    <td>{{ $row->idvendor }}</td>
                    <td>{{ $row->nama_vendor }}</td>
                    <td>{{ $row->badan_hukum === 'Y' ? 'Ya' : 'Tidak' }}</td>
                    <td>
                        <span class="badge {{ $row->status === 'A' ? 'on' : '' }}">
                            {{ $row->status === 'A' ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    <td class="aksi">
                        <a class="btn abu" href="{{ url('vendor') }}?edit={{ $row->idvendor }}">Ubah</a>
                        <form method="post" action="{{ url('vendor') }}" onsubmit="return confirm('Hapus vendor ini?')">
                            @csrf
                            <input type="hidden" name="aksi" value="hapus">
                            <input type="hidden" name="idvendor" value="{{ $row->idvendor }}">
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
    return n > 0 && confirm(n + ' vendor akan dihapus. Lanjutkan?');
}
</script>
@endsection