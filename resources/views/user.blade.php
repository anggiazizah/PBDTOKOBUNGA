@extends('layouts.app')

@section('judul', $judul)

@section('content')
@php
    $saya = session('user.iduser');
    $diriSendiri = $edit !== null && $edit->iduser == $saya;
@endphp

@if ($form)
    <div class="card">
        <form method="post" action="{{ url('user') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="iduser" value="{{ $edit->iduser ?? 0 }}">

            <label for="username">Username</label>
            <input id="username" name="username" maxlength="45" required
                   value="{{ $edit->username ?? '' }}">

            <label for="password">Password</label>
            <input id="password" name="password" type="password" minlength="6"
                   @required($edit === null)
                   placeholder="{{ $edit !== null ? 'Kosongkan bila tidak diganti' : 'Minimal 6 karakter' }}">

            <label for="idrole">Role</label>
            <select id="idrole" name="idrole" required @disabled($diriSendiri)>
                @foreach ($roles as $role)
                    <option value="{{ $role->idrole }}" @selected(($edit->idrole ?? 0) == $role->idrole)>
                        {{ $role->nama_role }}
                    </option>
                @endforeach
            </select>
            @if ($diriSendiri)
                <input type="hidden" name="idrole" value="{{ $edit->idrole }}">
                <small>Role akun sendiri tidak bisa diubah.</small>
            @endif

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('user') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span></span>
        <a class="btn" href="{{ url('user') }}?tambah=1">+ Tambah user</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('user') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
        @csrf
        <input type="hidden" name="aksi" value="nonaktif_massal">
        <span id="jml-terpilih">0</span> data dipilih
        <button class="btn merah" type="submit">Nonaktifkan Terpilih</button>
    </form>
</div>

<div class="tabel-scroll">
    <table>
        <thead>
            <tr>
                <th class="cb"><input type="checkbox" class="cb-semua" id="cb-semua"></th>
                <th>ID</th>
                <th>Username</th>
                <th>Role</th>
                <th>Status</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        <input type="checkbox" class="cb-row" name="ids[]" form="form-massal" value="{{ $row->iduser }}">
                    </td>
                    <td>{{ $row->iduser }}</td>
                    <td>{{ $row->username }}</td>
                    <td>{{ $row->nama_role }}</td>
                    <td>{{ $row->status == 1 ? 'Aktif' : 'Nonaktif' }}</td>
                    <td class="aksi">
                        <a class="btn abu" href="{{ url('user') }}?edit={{ $row->iduser }}">Ubah</a>
                        @if ($row->iduser != $saya)
                            <form method="post" action="{{ url('user') }}"
                                  @if ($row->status == 1) onsubmit="return confirm('Nonaktifkan user ini?')" @endif>
                                @csrf
                                <input type="hidden" name="aksi" value="{{ $row->status == 1 ? 'nonaktif' : 'aktif' }}">
                                <input type="hidden" name="iduser" value="{{ $row->iduser }}">
                                <button class="btn {{ $row->status == 1 ? 'merah' : 'abu' }}">
                                    {{ $row->status == 1 ? 'Nonaktifkan' : 'Aktifkan' }}
                                </button>
                            </form>
                            @if ($row->status != 1)
                                <form method="post" action="{{ url('user') }}" onsubmit="return confirm('Hapus user ini dari daftar?')">
                                    @csrf
                                    <input type="hidden" name="aksi" value="hapus">
                                    <input type="hidden" name="iduser" value="{{ $row->iduser }}">
                                    <button class="btn merah">Hapus</button>
                                </form>
                            @endif
                        @endif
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
    return n > 0 && confirm(n + ' user akan dinonaktifkan. Lanjutkan?');
}
</script>
@endsection