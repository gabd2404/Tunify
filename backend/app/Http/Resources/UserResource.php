<?php

namespace App\Http\Resources;

use App\Models\Favorite;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Auth;

class UserResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'name' => $this->name,
            'email' => $this->email,
            'created_at' => $this->created_at,
            'updated_at' => $this->updated_at,
            'favorites_info' => [
                "track_favorites" => Favorite::where(['user_id' => Auth::id(), 'item_type' => 'track'])->count(),
                "album_favorites" => Favorite::where(['user_id' => Auth::id(), 'item_type' => 'album'])->count(),
                "artist_favorites" => Favorite::where(['user_id' => Auth::id(), 'item_type' => 'artist'])->count(),
            ]
        ];
    }
}
