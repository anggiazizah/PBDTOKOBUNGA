# Toko Bunga

Aplikasi penjualan toko bunga (Laravel + MySQL) dengan dua role: **Admin** dan **Pembeli**.

## Persyaratan
PHP 8.3 atau lebih baru, Composer, MySQL.

## Cara menjalankan
1. Buat database kosong bernama `tokobunga`.
2. Impor `database/tokobunga.sql` (berisi tabel, view, dan stored procedure).
3. Salin `.env.example` menjadi `.env`. Kalau MySQL kamu memakai password, isi `DB_PASSWORD`.
4. Jalankan:
   ```bash
   composer install
   php artisan key:generate
   php artisan serve
   ```
5. Buka `http://127.0.0.1:8000`.

## Akun uji
|   Role  | Username |        Password         |
|---------|----------|-------------------------|
| Admin   |   admin  |  [password akun admin]  |
| Pembeli |  pembeli | [password akun pembeli] |

Akun baru yang mendaftar lewat halaman Daftar otomatis menjadi Pembeli.