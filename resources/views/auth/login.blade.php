<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Masuk - Toko Bunga</title>
    <link rel="stylesheet" href="{{ asset('assets/style.css') }}">
</head>
<body>
<main class="auth-page">

    <div class="merek-tengah">
        @include('partials.merek')
    </div>

    <div class="card">
        <h1>Masuk</h1>

        @if (session('ok'))
            <div class="flash ok">{{ session('ok') }}</div>
        @endif
        @if (session('err'))
            <div class="flash err">{{ session('err') }}</div>
        @endif

            <form method="post" action="{{ url('/') }}">
                @csrf
            <label for="username">Username</label>
            <input id="username" name="username" required autofocus>

            <label for="password">Password</label>
            <input id="password" name="password" type="password" required>

            <p><button class="btn">Masuk</button></p>
        </form>
            <p>Belum punya akun? <a href="{{ url('register') }}">Daftar</a></p>
    </div>
</main>
</body>
</html>
