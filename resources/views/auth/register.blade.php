<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrasi - Toko Bunga</title>
    <link rel="stylesheet" href="{{ asset('assets/style.css') }}">
</head>
<body>
<main class="auth-page">

     <div class="merek-tengah">
        @include('partials.merek')
    </div>

    <div class="card">
        <h1>Registrasi</h1>

        @if (session('err'))
            <div class="flash err">{{ session('err') }}</div>
        @endif

        <form method="post" action="{{ url('register') }}" autocomplete="off">
            @csrf

            <label for="username">Username</label>
            <input id="username" name="username" maxlength="45" required autofocus
                   value="{{ old('username') }}">

            <label for="password">Password</label>
            <input id="password" name="password" type="password" required>

            <label for="password2">Ulangi password</label>
            <input id="password2" name="password2" type="password" required>

            <p><button class="btn">Daftar</button></p>
        </form>

        <p>Sudah punya akun? <a href="{{ url('login') }}">Masuk</a></p>
    </div>
</main>
</body>
</html>
