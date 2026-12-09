<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ArtistsResource extends JsonResource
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
            'description' => $this->description,
            'poster_image' => $this->poster_image,
            'cover_image' => $this->cover_image,
            'genres' => $this->genres,
            'spotify_id' => $this->spotify_id,
            'status' => $this->status
        ];
    }
}
