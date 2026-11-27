<?php
namespace App\Http\Middleware;

use App\Repositories\AuthRepository;
use Closure;
use Illuminate\Http\Request;

class CekLogin
{
    public function __construct(private AuthRepository $auth)
    {
    }

    public function handle(Request $request, Closure $next)
    {
        $sesi = session('user');

        if (! $sesi) {
            return redirect('/');
        }

        $user = $this->auth->findById((int) ($sesi['iduser'] ?? 0));

        if (! $user) {
            $request->session()->flush();

            return redirect('/')->with('err', 'Sesi tidak valid. Silakan login lagi.');
        }

        if ($user->nama_role !== ($sesi['role'] ?? null) || $user->username !== ($sesi['username'] ?? null)) {
            session()->put('user', [
                'iduser'   => $user->iduser,
                'username' => $user->username,
                'role'     => $user->nama_role,
            ]);
        }

        return $next($request);
    }
}
