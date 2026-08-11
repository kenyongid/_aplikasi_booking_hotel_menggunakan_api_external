<?php

use Illuminate\Support\Facades\Route;

// Redirect root URL (/) langsung ke aplikasi client
Route::get('/', function () {
    return redirect('/client/index.php');
});