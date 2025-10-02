<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\TaskAttachmentController;
use App\Http\Controllers\Api\TaskController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Route::get('/user', function (Request $request) {
//     return $request->user();
// })->middleware('auth:sanctum');

Route::prefix('auth')->group(function () {
    Route::post('login', [AuthController::class, 'login']);
    Route::post('logout', [AuthController::class, 'logout'])->middleware('auth:api');
    Route::get('me', [AuthController::class, 'me'])->middleware('auth:api');
});

Route::middleware('auth:api')->group(function () {
    // TASK
    Route::get('/tasks', [TaskController::class, 'index']);   // List tasks
    Route::get('/tasks/{id}', [TaskController::class, 'show']); // detail task
    Route::post('/tasks', [TaskController::class, 'store']);  // Create task
    Route::put('/tasks/{id}', [TaskController::class, 'update']); // Update task
    Route::delete('/tasks/{id}', [TaskController::class, 'destroy']); // Delete task

    // TASK ATTACHMENT
    Route::post('/tasks/{id}/attachments', [TaskAttachmentController::class, 'store']);
    Route::get('/attachments/{id}/download', [TaskAttachmentController::class, 'download']);
    Route::delete('/attachments/{id}', [TaskAttachmentController::class, 'destroy']);
});
