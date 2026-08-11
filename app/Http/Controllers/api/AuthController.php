<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;

class AuthController extends Controller
{
    // REGISTER
    public function register(Request $request) {
        $request->validate([
            'username' => 'required|unique:users',
            'email' => 'required|email|unique:users',
            'password' => 'required'
        ]);

        $user = User::create([
            'username' => $request->username,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role' => 'client' // Default role
        ]);

        return response()->json([
            'status' => 'success',
            'message' => 'User created successfully',
        ], 201);
    }

    // LOGIN
    public function login(Request $request) {
        if (!Auth::attempt($request->only('username', 'password'))) {
            return response()->json([
                'status' => 'error',
                'message' => 'Invalid login details'
            ], 401);
        }

        $user = User::where('username', $request->username)->firstOrFail();
        
        // BIKIN TOKEN PAKAI SANCTUM
        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'status' => 'success',
            'message' => 'Login successful',
            'token' => $token,
            'role' => $user->role,
            'username' => $user->username
        ]);
    }

    // LOGOUT
    public function logout(Request $request) {
        // Hapus token yang sedang dipakai
        $request->user()->currentAccessToken()->delete();
        return response()->json(['status' => 'success', 'message' => 'Logged out']);
    }

    // CEK SESSION (Untuk Client)
    public function me(Request $request) {
        return response()->json([
            'loggedIn' => true,
            'username' => $request->user()->username,
            'role' => $request->user()->role
        ]);
    }
}