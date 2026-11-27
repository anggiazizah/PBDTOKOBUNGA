<?php
namespace App\Http\Controllers;

use App\Repositories\BarangRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class BarangController extends Controller
{
    private const ENTITY = 'Barang';

    public const JENIS = [
        'P' => 'Bunga potong',
        'L' => 'Bunga pelengkap',
        'D' => 'Daun pelengkap',
        'B' => 'Bunga buatan',
        'K' => 'Kemasan',
        'A' => 'Aksesori',
    ];

    public function index(Request $request, BarangRepository $repository)
    {
        $judul  = 'Barang';
        $edit   = $request->filled('edit') ? $repository->find((int) $request->query('edit')) : null;
        $form   = $request->has('tambah') || $edit !== null;
        $rows   = $repository->all();
        $JENIS  = self::JENIS;
        $satuan = $repository->activeUnits();

        return view('barang', compact('judul', 'edit', 'form', 'rows', 'JENIS', 'satuan'));
    }

    public function aksi(Request $request, BarangRepository $repository)
    {
        try {
            $aksi = $request->input('aksi');

            if ($aksi === 'simpan') {
                $id       = (int) $request->input('idbarang', 0);
                $nama     = trim((string) $request->input('nama', ''));
                $jenis    = (string) $request->input('jenis', '');
                $idsatuan = (int) $request->input('idsatuan', 0);
                $status   = (int) $request->input('status', 1);
                $harga    = filter_var($request->input('harga', ''), FILTER_VALIDATE_INT);

                if ($nama === '' || $idsatuan <= 0) {
                    throw new \RuntimeException('Nama dan satuan wajib diisi.');
                }
                if (! isset(self::JENIS[$jenis])) {
                    throw new \RuntimeException('Jenis barang tidak valid.');
                }
                if ($harga === false || $harga < 0) {
                    throw new \RuntimeException('Harga harus bilangan bulat >= 0.');
                }

                // BARU: status hanya boleh 0 atau 1
                if (! in_array($status, [0, 1], true)) {
                    throw new \RuntimeException('Status harus Aktif atau Nonaktif.');
                }

                // BARU: satuan harus yang aktif (kecuali satuan lama barang ini saat diedit)
                $aktif = array_map(fn ($u) => (int) $u->idsatuan, $repository->activeUnits());
                $lama  = $id > 0 ? (int) ($repository->find($id)->idsatuan ?? 0) : 0;
                if (! in_array($idsatuan, $aktif, true) && $idsatuan !== $lama) {
                    throw new \RuntimeException('Satuan tidak valid atau sudah nonaktif.');
                }

                $repository->save($id, [
                    'jenis'    => $jenis,
                    'nama'     => $nama,
                    'idsatuan' => $idsatuan,
                    'status'   => $status,
                    'harga'    => $harga,
                ]);
                session()->flash('ok', self::ENTITY . ($id > 0 ? ' diperbarui.' : ' ditambahkan.'));
            } elseif ($aksi === 'hapus') {
                $repository->delete((int) $request->input('idbarang', 0));
                session()->flash('ok', self::ENTITY . ' dihapus.');
            } elseif ($aksi === 'hapus_massal') {
                $jumlah = $repository->deleteMany((array) $request->input('ids', []));
                session()->flash('ok', $jumlah . ' ' . self::ENTITY . ' dihapus.');
            }
        } catch (QueryException $e) {
            session()->flash('err', DbError::pesan($e, self::ENTITY));
        } catch (\RuntimeException $e) {
            session()->flash('err', $e->getMessage());
        }

        return redirect('barang');
    }
}
