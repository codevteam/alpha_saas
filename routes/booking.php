<?php

use App\Http\Controllers\Booking\BookingController;

Route::middleware('auth')->group(function () {
    Route::get('/bookings', [BookingController::class, 'index'])->name('bookings.index');

    Route::prefix('api')->group(function () {
        Route::get('/bookings', [BookingController::class, 'list'])->name('api.bookings.list');
        Route::post('/bookings', [BookingController::class, 'store'])->name('api.bookings.store');;
        Route::put('/bookings/{id}', [BookingController::class, 'update'])->name('api.bookings.update');;
        Route::delete('/bookings/{id}', [BookingController::class, 'destroy'])->name('api.bookings.destroy');;
    });
});
