<?php

namespace App\Http\Controllers\RestApi;

use App\Models\Album;
use App\Models\Artist;
use App\Models\Track;
use App\Services\SpotifyService;
use App\Support\ApiResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Redis;

class SearchController extends Controller
{
    private $spotifyService;
    public function __construct(SpotifyService $spotifyService)
    {
        $this->spotifyService = $spotifyService;
    }


    public function show(Request $request)
    {
        $request->validate([
            'query' => 'required'
        ]);

        $artistModel = new Artist();
        $trackModel = new Track();
        $albumModel = new Album();

        $query = $request->input("query");
        $hashQuery = md5($query);

        $cached = Redis::get($hashQuery);
        if($cached != null) {
            return ApiResponse::success(json_decode($cached));
        }

        $result = $this->spotifyService->findItems($query);
        if (!$result) {
            $result =  [
                'artists' => $artistModel->whereLike('name', "%$query%")->get(),
                'albums' => $albumModel->whereLike('name', "%$query%")->get(),
                'tracks' =>  $trackModel->whereLike('name', "%$query%")->get()
            ];
            return ApiResponse::success($result);
        }

        Redis::set($hashQuery, json_encode($result), 'EX', 3600);

        return ApiResponse::success($result);
    }
}
