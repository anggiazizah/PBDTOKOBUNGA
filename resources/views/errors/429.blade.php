<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Terlalu Banyak Percobaan - Toko Bunga</title>
    <link rel="stylesheet" href="{{ asset('assets/style.css') }}">
</head>
<body>
<main class="auth-page">

    <div class="merek-tengah">
        @include('partials.merek')
    </div>

    @php
        $tunggu = (int) ($exception->getHeaders()['Retry-After'] ?? 60);
    @endphp

    <div class="card">
        <h1>Terlalu banyak percobaan</h1>

        <div class="flash err">
            Kamu terlalu sering mencoba dalam waktu singkat.
            Silakan tunggu sekitar {{ $tunggu }} detik, lalu coba lagi.
        </div>

        <p><a class="btn" href="{{ url('/') }}">Kembali ke halaman masuk</a></p>
    </div>
</main>
</body>
</html>
