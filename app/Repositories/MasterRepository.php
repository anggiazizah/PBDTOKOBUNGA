<?php
namespace App\Repositories;

use Illuminate\Support\Facades\DB;

abstract class MasterRepository
{
    protected string $table; // hanya untuk INSERT/UPDATE/DELETE
    protected string $view;  // semua SELECT lewat view ini
    protected string $primaryKey;
    protected array $fields; // kolom yang boleh disimpan

    public function all(): array
    {
        return DB::select("SELECT * FROM {$this->view} ORDER BY {$this->primaryKey}");
    }

    public function find(int $id): ?object
    {
        $rows = DB::select("SELECT * FROM {$this->view} WHERE {$this->primaryKey} = ?", [$id]);

        return $rows[0] ?? null;
    }

    public function save(int $id, array $values): void
    {
        $values = array_intersect_key($values, array_flip($this->fields));

        if ($id > 0) {
            $set = implode(', ', array_map(fn($f) => "$f = ?", array_keys($values)));
            DB::update(
                "UPDATE {$this->table} SET $set WHERE {$this->primaryKey} = ?",
                [ ...array_values($values), $id]
            );
            return;
        }

        $kolom = implode(', ', array_keys($values));
        $tanda = implode(', ', array_fill(0, count($values), '?'));
        DB::insert("INSERT INTO {$this->table} ($kolom) VALUES ($tanda)", array_values($values));
    }

    public function delete(int $id): void
    {
        DB::delete("DELETE FROM {$this->table} WHERE {$this->primaryKey} = ?", [$id]);
    }

    public function deleteMany(array $ids): int
    {
        if ($ids === []) {
            return 0;
        }
        $ids   = array_values(array_map('intval', $ids));
        $tanda = implode(', ', array_fill(0, count($ids), '?'));

        return DB::delete("DELETE FROM {$this->table} WHERE {$this->primaryKey} IN ($tanda)", $ids);
    }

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
}
