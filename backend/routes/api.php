<?php

use App\Http\Controllers\RestApi;
use App\Http\Controllers\RestApi\AlbumsController;
use App\Http\Controllers\RestApi\ArtistsController;
use App\Http\Controllers\RestApi\AuthController;
use App\Http\Controllers\RestApi\ConfigController;
use App\Http\Controllers\RestApi\HomeController;
use App\Http\Controllers\RestApi\SearchController;
use App\Http\Controllers\RestApi\TracksController;
use App\Http\Controllers\RestApi\UsersController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use PSpell\Config;

Route::post('/login', [AuthController::class, 'auth'])->name('api.auth');

//CONFIG CONTROLLER
Route::prefix("config")->controller(ConfigController::class)->group(function () {
    Route::get('/', 'index')->name('config.api.index');
});

//ARTISTS CONTROLLER
Route::prefix("artists")->controller(ArtistsController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/all', 'index')->name('artists.api.index');
    Route::get('/{id}', 'show')->name('artists.api.show');
});

//ALBUMS CONTROLLER
Route::prefix("albums")->controller(AlbumsController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/all', 'index')->name('albums.api.index');
    Route::get('/{id}', 'show')->name('albums.api.show');
});


//SEARCH CONTROLLER
Route::prefix("search")->controller(SearchController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/', 'show')->name('search.api.index');
});

//HOME CONTROLLER
Route::prefix("home")->controller(HomeController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/', 'index')->name('home.api.artist.index');

});


Route::prefix("users")->controller(UsersController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/info', 'index')->name('users.api.info');
    Route::post('/favorite/add', 'addToFavorite')->name('users.api.favorite.add');
    Route::post('/favorite/delete', 'delFromFavorite')->name('users.api.favorite.delete');
    Route::get('/favorite/all', 'showFavorites')->name('users.api.favorite.all');

});


Route::prefix("tracks")->controller(TracksController::class)->middleware(['auth:sanctum', 'customer'])->group(function () {
    Route::get('/{id}', 'show')->name('tracks.api.show');
});