<?php

use App\Http\Controllers\Admin\ArtistController;
use App\Http\Controllers\Admin\HomeController;
use App\Http\Controllers\Admin\ProfileController;
use App\Http\Controllers\Admin\UserController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\Admin\AuthController;
use App\Http\Controllers\Admin\SettingsController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return redirect()->route('login');
});

Route::get('/admin/login', [AuthController::class, 'index'])->name('login');
Route::post('/admin/authenticate', [AuthController::class, 'authenticate'])->name('admin.authenticate');
Route::get('/admin/logout', [AuthController::class, 'logout'])->name('admin.logout');

//ADMIN ROUTES
Route::prefix('admin')->middleware(['auth', 'admin'])->group(function () {

    Route::get('/dashboard', [HomeController::class, 'index'])->name('admin.dashboard');

    //Profiles routes
    Route::prefix('profile')->group(function () {
        Route::get('/', [ProfileController::class, 'index'])->name('admin.profile');
        Route::post('/edit', [ProfileController::class, 'doEdit'])->name('admin.profile.edit');
    });

    //User routes
    Route::prefix('users')->group(function () {
        Route::get('/add', [UserController::class, 'add'])->name('admin.add.user');
        Route::post('/save', [UserController::class, 'save'])->name('admin.save.user');
        Route::get('/manage', [UserController::class, 'index'])->name('admin.manage.user');
        Route::get('/delete/{id}', [UserController::class, 'delete'])->name('admin.delete.user');
        Route::get('/edit/{id}', [UserController::class, 'edit'])->name('admin.edit.user');
        Route::post('/doEdit', [UserController::class, 'doEdit'])->name('admin.doEdit.user');
    });
    
    //Setting route
    
    Route::prefix('settings')->group(function () {
        Route::get('/', [SettingsController::class, 'index'])->name('admin.settings.index');
        Route::post('/doEdit', [SettingsController::class, 'doEdit'])->name('admin.settings.doEdit');
    });


    //Spotify routes
    // Route::post('/spotify/test', [AdminController::class, 'spotifyCheck'])->name('admin.spotify.check');
});
