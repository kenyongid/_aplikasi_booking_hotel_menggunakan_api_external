<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    use HasFactory;

    public $timestamps = false; // Tabel kamu ga ada created_at/updated_at

    protected $fillable = [
        'customer',
        'hotel',
        'date',
        'nights',
    ];
}