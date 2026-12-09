<?php

namespace App\Http\Controllers\RestApi;

use App\Models\Album;
use App\Models\Artist;
use App\Support\ApiResponse;
use Illuminate\Http\Request;

class HomeController extends Controller
{
    public function index() 
    {
        $artist = Artist::limit(10)->get();
        $albums = Album::limit(10)->with('artists')->get();
        return [
            'top_artist' => $artist,
            'top_album' => $albums
        ];
    }
}
