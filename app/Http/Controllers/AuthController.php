<?php
namespace App\Http\Controllers;

use App\Repositories\AuthRepository;
use App\Support\DbError;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function form()
    {
        if (session()->has('user')) {
            return redirect('/dashboard');
        }

        return view('auth.login');
    }

    public function login(Request $request, AuthRepository $auth)
    {
        $user = $auth->findLogin(trim((string) $request->input('username')));

        if (! $user || ! password_verify((string) $request->input('password'), $user->password)) {
            return back()->with('err', 'Username atau password salah.');
        }

        $request->session()->regenerate();
        $request->session()->put('user', [
            'iduser'   => $user->iduser,
            'username' => $user->username,
            'role'     => $user->nama_role,
        ]);

        return redirect('/dashboard');
    }

    public function logout(Request $request)
    {
        $request->session()->flush();

        return redirect('/');
    }

    public function formRegister()
    {
        if (session()->has('user')) {
            return redirect('/dashboard');
        }

        return view('auth.register');
    }

    public function register(Request $request, AuthRepository $auth)
    {
        if (session()->has('user')) {
            return redirect('/dashboard');
        }

        $username   = trim((string) $request->input('username'));
        $password   = (string) $request->input('password');
        $konfirmasi = (string) $request->input('password2');

        try {
            if (!preg_match('/^[A-Za-z0-9_.]{3,45}$/', $username)) {
                throw new \RuntimeException('Username 3-45 karakter: huruf, angka, titik, atau garis bawah.');
            }
            if (strlen($password) > 72) {
            throw new \RuntimeException('Password maksimal 72 karakter.');
            }
            if ($password !== $konfirmasi) {
                throw new \RuntimeException('Konfirmasi password tidak sama.');
            }

            $auth->registerBuyer($username, $password);
            session()->flash('ok', 'Registrasi berhasil. Silakan masuk.');

            return redirect('/');
        } catch (QueryException $e) {
            $pesan = ($e->errorInfo[1] ?? 0) == 1062
                ? 'Username sudah dipakai.'
                : DbError::pesan($e, 'User');
        } catch (\RuntimeException $e) {
            $pesan = $e->getMessage();
        }

        return back()->withInput($request->only('username'))->with('err', $pesan);
    }
}
