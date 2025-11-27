<?php

use App\Http\Controllers\Customer\CustomerController;

Route::middleware('auth')->group(function () {
    Route::get('/customers', [CustomerController::class, 'index'])->name('customer.index');

    Route::prefix('api')->group(function () {
        Route::get('/customers', [CustomerController::class, 'list'])->name('api.customer.list');
        Route::post('/customers', [CustomerController::class, 'store'])->name('api.customer.store');;
        Route::put('/customers/{id}', [CustomerController::class, 'update'])->name('api.customer.update');;
        Route::delete('/customers/{id}', [CustomerController::class, 'destroy'])->name('api.customer.destroy');;
    });
});
