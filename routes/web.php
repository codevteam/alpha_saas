<?php

use Illuminate\Support\Facades\Route;
use Inertia\Inertia;
/*
Route::get('/', function () {
    return Inertia::render('Welcome');
})->name('home');*/

Route::get('/', function () {
    return redirect('/login');
})->name('home');

/*Route::get('dashboard', function () {
    return Inertia::render('Dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');*/

Route::get('dashboard', function () {
    return redirect('/bookings');
})->middleware(['auth', 'verified'])->name('dashboard');

require __DIR__.'/customer.php';
require __DIR__.'/booking.php';
require __DIR__.'/settings.php';
require __DIR__.'/auth.php';
