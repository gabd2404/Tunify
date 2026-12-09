<?php

namespace App\Http\Controllers\RestApi;

use App\Http\Resources\AlbumResource;
use App\Http\Resources\ArtistResource;
use App\Http\Resources\FavoritesResource;
use App\Http\Resources\TrackResource;
use App\Http\Resources\UserResource;
use App\Models\Album;
use App\Models\Artist;
use App\Models\Favorite;
use App\Models\Track;
use App\Models\User;
use App\Support\ApiResponse;
use Auth;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Validation\Rule;

class UsersController extends Controller
{
    public function index()
    {
        $userID = Auth::id();
        $loggedInfo = User::find($userID);
        $userResource = new UserResource($loggedInfo);
        return ApiResponse::success($userResource);
    }

    public function addToFavorite(Request $request)
    {
        $request->validate([
            "item_id" => 'required|integer',
            "item_type" => ['required', Rule::in(['album', 'track', 'artist'])]
        ]);

        $itemId = $request->input('item_id');
        $itemType = $request->input('item_type');
        $favorite = Favorite::where(['item_id' => $itemId, 'item_type' => $itemType, "user_id" => Auth::id()])->first();
        if ($favorite != null) {
            return ApiResponse::error("Item altready taken!", 422);
        }

        $artist = Artist::find($itemId);
        $album = Album::find($itemId);
        $track = Track::find($itemId);
        if ($track == null && $album == null && $track == null) {
            return ApiResponse::error("Item not found in db!", 404);
        }

        Favorite::create([
            "item_id" => $itemId,
            "item_type" => $itemType,
            "user_id" => Auth::id()
        ]);

        return Response("", 204);
    }

    public function delFromFavorite(Request $request)
    {
        $request->validate([
            "item_id" => 'required|integer',
            "item_type" => ['required', Rule::in(['album', 'track', 'artist'])]
        ]);

        $itemId = $request->input('item_id');
        $itemType = $request->input('item_type');
        $favorite = Favorite::where(['item_id' => $itemId, 'item_type' => $itemType, "user_id" => Auth::id()])->first();
        if ($favorite == null) {
            return ApiResponse::error("Item not exist!", 422);
        }



        Favorite::where([
            "item_id" => $itemId,
            "item_type" => $itemType,
            "user_id" => Auth::id()
        ])->delete();

        return Response("", 204);
    }

    public function showFavorites()
    {
        $favorites = Favorite::with('item')
            ->where('user_id', Auth::id())
            ->get();

        return response()->json([
            'albums' => AlbumResource::collection(
                $favorites->where('item_type', 'album')->pluck('item')
            ),
            'tracks' => TrackResource::collection(
                $favorites->where('item_type', 'track')->pluck('item')
            ),
            'artists' => ArtistResource::collection(
                $favorites->where('item_type', 'artist')->pluck('item')
            ),
        ]);
    }
}
