<?php

namespace App\Http\Resources;

use App\Models\Favorite;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Auth;

class TrackResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'artists' => $this->artists,
            'album' => $this->album,
            'album_id' => $this->album_id,
            'spotify_id' => $this->spotify_id,
            'duration_ms' => $this->duration_ms,
            'youtube_id' => $this->youtube_id,
            'related_tracks' => $this->album->tracks->map(function ($track) {
                $track->is_favorite = true; // Your favorite condition
                return $track;
            }),
            'is_favorite' => (
                Favorite::where(['item_id' => $this->id, 'item_type' => 'track', 'user_id' => Auth::id()])->first() == null
            ) ?
                false :
                true,
            'release_date' => $this->release_date,
            'status' => $this->status
        ];
    }
}
