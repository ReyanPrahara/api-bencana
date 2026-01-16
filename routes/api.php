<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\BencanaController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
| Here is where you can register API routes for your application.
|--------------------------------------------------------------------------
*/

Route::get('/bencana', [BencanaController::class, 'index']);
Route::post('/bencana', [BencanaController::class, 'store']);
Route::get('/bencana/{id}', [BencanaController::class, 'show']);
Route::put('/bencana/{id}', [BencanaController::class, 'update']);
Route::delete('/bencana/{id}', [BencanaController::class, 'destroy']);
