@extends('layouts.app')

@section('judul', $judul)

@section('content')
@if ($form)
    <div class="card">
        <form method="post" action="{{ url('margin') }}">
            @csrf
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="idmargin_penjualan" value="{{ $edit->idmargin_penjualan ?? 0 }}">

            <label for="persen">Persen margin (%)</label>
            <input id="persen" name="persen" type="number" min="0" max="100" step="0.01" required
                   value="{{ $edit->persen ?? '' }}">

            <p>
                <button class="btn">Simpan</button>
                <a class="btn abu" href="{{ url('margin') }}">Batal</a>
            </p>
        </form>
    </div>
@else
    <div class="bar">
        <span>Hanya satu margin yang boleh aktif.</span>
        <a class="btn" href="{{ url('margin') }}?tambah=1">+ Tambah margin</a>
    </div>
@endif

<div class="toolbar-massal" id="toolbar-massal">
    <form method="post" action="{{ url('margin') }}" id="form-massal" onsubmit="return konfirmasiMassal()">
        @csrf
        <input type="hidden" name="aksi" value="hapus_massal">
        <span id="jml-terpilih">0</span> data dipilih
        <button class="btn merah" type="submit">Hapus Terpilih (nonaktif)</button>
    </form>
</div>

<div class="tabel-scroll">
    <table>
        <thead>
            <tr>
                <th class="cb"><input type="checkbox" class="cb-semua" id="cb-semua"></th>
                <th>ID</th>
                <th>Margin</th>
                <th>Status</th>
                <th>Diubah oleh</th>
                <th>Diperbarui</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($rows as $row)
                <tr>
                    <td class="cb">
                        {{-- margin aktif tidak bisa dipilih untuk hapus massal --}}
                        @if (!$row->status)
                            <input type="checkbox" class="cb-row" name="ids[]" form="form-massal"
                                   value="{{ $row->idmargin_penjualan }}">
                        @endif
                    </td>
                    <td>{{ $row->idmargin_penjualan }}</td>
                    <td>{{ (float) $row->persen }}%</td>
                    <td>
                        <span class="badge {{ $row->status ? 'on' : '' }}">
                            {{ $row->status ? 'Aktif' : 'Nonaktif' }}
                        </span>
                    </td>
                    <td>{{ $row->username }}</td>
                    <td>{{ $row->updated_at }}</td>
                    <td class="aksi">
                        @if (!$row->status)
                            <form method="post" action="{{ url('margin') }}">
                                @csrf
                                <input type="hidden" name="aksi" value="aktifkan">
                                <input type="hidden" name="idmargin_penjualan" value="{{ $row->idmargin_penjualan }}">
                                <button class="btn hijau">Aktifkan</button>
                            </form>
                        @endif

                        @if (!$row->status)
                        <a class="btn abu" href="{{ url('margin') }}?edit={{ $row->idmargin_penjualan }}">Ubah</a>
                        @endif

                        <form method="post" action="{{ url('margin') }}" onsubmit="return confirm('Hapus margin ini?')">
                            @csrf
                            <input type="hidden" name="aksi" value="hapus">
                            <input type="hidden" name="idmargin_penjualan" value="{{ $row->idmargin_penjualan }}">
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
    return n > 0 && confirm(n + ' margin nonaktif akan dihapus. Lanjutkan?');
}
</script>
@endsection