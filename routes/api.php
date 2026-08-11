<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\BookingController;
use Illuminate\Support\Facades\Http; // Wajib import Http Client

// --- Public Routes ---
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

// --- Protected Routes (Perlu Token) ---
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/logout', [AuthController::class, 'logout']);
    Route::get('/session', [AuthController::class, 'me']);
    
    // CRUD Booking
    Route::get('/bookings', [BookingController::class, 'index']);
    Route::get('/bookings/{id}', [BookingController::class, 'show']);
    Route::post('/bookings', [BookingController::class, 'store']);
    Route::put('/bookings/{id}', [BookingController::class, 'update']);
    Route::delete('/bookings/{id}', [BookingController::class, 'destroy']);
    
    // --- FITUR TAMBAHAN: NEWS API PROXY ---
    // Mengambil berita Travel dari NewsAPI.org lewat Server Laravel
    Route::get('/news', function () {
        // Ganti dengan API Key kamu dari newsapi.org jika punya sendiri
        // Ini contoh key public (mungkin ada limit)
        $apiKey = '4f386e0669fb4df09ed1ce0f94c58698'; 
        
        $response = Http::withHeaders([
            'User-Agent' => 'LaravelHotelApp/1.0'
        ])->get('https://newsapi.org/v2/everything?q=bitcoin', [
            'q' => 'travel hotel',
            'language' => 'id', // Berita bahasa Indonesia
            'sortBy' => 'publishedAt',
            'pageSize' => 6, // Ambil 6 berita saja
            'apiKey' => $apiKey
        ]);

        return $response->wait()->json();
    });
});