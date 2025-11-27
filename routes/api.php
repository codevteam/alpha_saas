<?php
use App\Http\Controllers\Api\UploadController;
use App\Http\Controllers\Api\CustomerController;


Route::post('/upload-temp', [UploadController::class, 'uploadTemp']);
Route::get('/temp-file/{uuid}', [UploadController::class, 'serveTemp']);


Route::post('/customers', [CustomerController::class, 'store']);
Route::put('/customers/{id}', [CustomerController::class, 'update']);
