<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\GuestController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\EventController;
use App\Http\Controllers\InviteController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\NeedController;
use App\Http\Controllers\StatusController;
use App\Http\Controllers\GuestCountController;
use App\Http\Controllers\DressCodeController;
use App\Http\Controllers\InvitationController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');


Route::post('roles', [RoleController::class, 'store']);
Route::get('roles', [RoleController::class, 'index']);
Route::get('roles/{id}', [RoleController::class, 'show']);
Route::put('roles/{id}', [RoleController::class, 'update']);
Route::delete('roles/{id}', [RoleController::class, 'destroy']);

Route::apiResource('guests', GuestController::class);
Route::post('guests/import', [GuestController::class, 'import']);

Route::apiResource('admins', AdminController::class);
Route::apiResource('events', EventController::class);
Route::apiResource('invites', InviteController::class);
Route::post('/login', [AuthController::class, 'login']);
Route::apiResource('needs', NeedController::class);
Route::apiResource('statuses', StatusController::class);
Route::apiResource('guest_counts', GuestCountController::class);
Route::apiResource('dress-codes', DressCodeController::class);
Route::get('/event/{id}/export-pdf', [EventController::class, 'exportEventPdf']);

Route::apiResource('invitations', InvitationController::class);


