<?php

namespace App\Http\Controllers\RestApi;

use App\Http\Resources\ArtistResource;
use App\Models\Artist;
use App\Support\ApiResponse;
use Illuminate\Http\Request;

class ArtistsController extends Controller
{
    public function index() 
    {
        $artist = Artist::paginate(10);
        if($artist == null) {
            return ApiResponse::error("Artista non trovato!", 404);
        }

        return ApiResponse::success($artist);  
    }

    public function show($id)
    {
        request()->merge(['id' => $id]);

        request()->validate([
        'id' => 'integer'
        ]);
        
        $artistsModel = new Artist();
        $artist = Artist::find($id);
        if($artist == null) {
            return ApiResponse::error("Artista non trovato!", 404);
        }
        
        return ApiResponse::success(new ArtistResource($artist));
    }
}
