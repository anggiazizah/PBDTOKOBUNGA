<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('judul', 'Aplikasi') - Toko Bunga</title>
    <link rel="stylesheet" href="{{ asset('assets/style.css') }}">
</head>
<body>
<nav>
        @include('partials.merek')
        @foreach (config('menu') as $path => [$label, $roles])
        @if (in_array(session('user.role'), $roles, true))
            <a href="{{ url($path) }}" class="{{ request()->is($path.'*') ? 'aktif' : '' }}">{{ $label }}</a>
        @endif
    @endforeach
    <span class="kanan">
        {{ session('user.username') }} ·
        <form method="post" action="{{ url('logout') }}" style="display:inline">
            @csrf
            <button class="btn">Keluar</button>
        </form>
    </span>
</nav>
<main>
    @if (session('ok'))  <div class="flash ok">{{ session('ok') }}</div> @endif
    @if (session('err')) <div class="flash err">{{ session('err') }}</div> @endif
    <h1>@yield('judul')</h1>
    @yield('content')
</main>

<script>
document.addEventListener('wheel', function (e) {
    if (document.activeElement && document.activeElement.type === 'number') {
        document.activeElement.blur();
    }
});
</script>
</body>
</html>
