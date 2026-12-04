<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

class MarginRepository extends MasterRepository
{
    protected string $table      = 'margin_penjualan';
    protected string $view       = 'v_margin';
    protected string $primaryKey = 'idmargin_penjualan';
    protected array $fields      = ['persen', 'status', 'iduser'];

    public function all(): array
    {
        return DB::select('SELECT * FROM v_margin ORDER BY persen');
    }

    // Margin baru selalu nonaktif; diaktifkan lewat tombol Aktifkan.
    public function saveMargin(int $id, float $persen, int $userId): void
    {
        // BARU: margin yang sedang aktif tidak boleh diubah
        if ($id > 0) {
            $row = $this->find($id);
            if ((int) ($row->status ?? 0) === 1) {
                throw new \RuntimeException('Margin yang sedang aktif tidak boleh diubah. Buat margin baru lalu aktifkan.');
            }
        }

        $values = ['persen' => $persen, 'iduser' => $userId];

        if ($id === 0) {
            $values['status'] = 0;
        }

        $this->save($id, $values);
    }

    // Margin dicek ada di sini; sp_aktifkan_margin hanya menjalankan UPDATE-nya.
    public function activate(int $id, int $userId): void
    {
        if ($this->find($id) === null) {
            throw new \RuntimeException('Margin tidak ditemukan.');
        }

        // dua UPDATE di SP harus berhasil bersama: dibungkus transaksi Laravel
        DB::transaction(fn () => DB::statement('CALL sp_aktifkan_margin(?, ?)', [$id, $userId]));
    }

    public function deleteInactive(int $id): void
    {
        $row = $this->find($id);

        if ((int) ($row->status ?? 0) === 1) {
            throw new \RuntimeException('Margin yang sedang aktif tidak boleh dihapus. Aktifkan margin lain dulu.');
        }

        $this->delete($id);
    }

    public function deleteManyInactive(array $ids): int
    {
        if ($ids === []) {
            return 0;
        }

        $ids   = array_values(array_map('intval', $ids));
        $tanda = implode(', ', array_fill(0, count($ids), '?'));

        return DB::delete(
            "DELETE FROM {$this->table} WHERE {$this->primaryKey} IN ($tanda) AND status = 0",
            $ids
        );
    }
}