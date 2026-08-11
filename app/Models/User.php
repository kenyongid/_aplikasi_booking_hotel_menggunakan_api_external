<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens; // <--- PENTING

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable; 

    public $timestamps = false; // Karena tabel users kamu ga ada created_at/updated_at default

    protected $fillable = [
        'username', // Ganti name jadi username
        'email',
        'password',
        'role',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected function casts(): array
    {
        return [
            'password' => 'hashed',
        ];
    }
}