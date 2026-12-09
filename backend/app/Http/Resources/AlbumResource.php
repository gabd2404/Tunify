<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class AlbumResource extends JsonResource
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
            'tracks' => TrackResource::collection($this->tracks->
                          unique('name')
                            ->values()),
            'poster_image' => $this->poster_image,
            'cover_image' => $this->cover_image,
            'spotify_id' => $this->spotify_id,
            'release_date' => $this->release_date,
            'status' => $this->status
        ];
    }
}
