@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($form)
    <div class="card">
        <form method="post" action="{{ url('role') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="idrole" value="{{ $edit->idrole ?? 0 }}">

            <label for="nama_role">Nama role</label>
            <input id="nama_role" name="nama_role" maxlength="100" required
                   value="{{ $edit->nama_role ?? '' }}">

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('role') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('role') }}?tambah=1">+ Tambah role</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('role') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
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
                <th>Nama role</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        <input type="checkbox" class="cb-row" name="ids[]" form="form-massal" value="{{ $row->idrole }}">
                    </td>
                    <td>{{ $row->idrole }}</td>
                    <td>{{ $row->nama_role }}</td>
                    <td class="aksi">
                        <a class="btn abu" href="{{ url('role') }}?edit={{ $row->idrole }}">Ubah</a>
                        <form method="post" action="{{ url('role') }}" onsubmit="return confirm('Hapus role ini?')">
                            @csrf
                            <input type="hidden" name="aksi" value="hapus">
                            <input type="hidden" name="idrole" value="{{ $row->idrole }}">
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
    return n > 0 && confirm(n + ' role akan dihapus. Lanjutkan?');
}
</script>
@endsection