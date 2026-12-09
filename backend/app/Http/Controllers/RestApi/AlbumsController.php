<?php

namespace App\Http\Controllers\RestApi;

use App\Http\Resources\AlbumResource;
use App\Models\Album;
use App\Services\SpotifyService;
use App\Support\ApiResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Redis;

use function Pest\Laravel\get;

class AlbumsController extends Controller
{

    private $spotifyService;
    public function __construct(SpotifyService $spotifyService)
    {
        $this->spotifyService = $spotifyService;
    }

    public function index()
    {
        $albums = Album::with('artists')->paginate();
        return ApiResponse::success($albums);
    }

    public function show($id)
    {
        request()->merge(['id' => $id]);

        request()->validate([
            'id' => 'integer'
        ]);

        $album = Album::find($id);
        if ($album == null) {
            return ApiResponse::error("Album non trovato", 404);
        }

        $spotifyId = $album['spotify_id'];

        $hashAlbumTracks = md5($spotifyId);
        $redisKeyName = "ALBUM_TRACKS_$hashAlbumTracks";

        if (Redis::get($redisKeyName) == null) {
            $this->spotifyService->findAlbumTracks($spotifyId, $id);
            Redis::set($redisKeyName, '1', 'EX', 86400);
        }


        $albumResource = new AlbumResource($album);
        return ApiResponse::success($albumResource);
    }
}
