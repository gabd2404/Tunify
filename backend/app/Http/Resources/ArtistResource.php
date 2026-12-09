<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use App\Http\Resources\TrackResource;
use Illuminate\Http\Resources\Json\JsonResource;

class ArtistResource extends JsonResource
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
            'plot' => $this->plot,
            'description' => $this->description,
            'poster_image' => $this->poster_image,
            'cover_image' => $this->cover_image,
            'tracks' => TrackResource::collection($this->tracks->
                          unique('name')
                            ->values()),
            'albums' => AlbumResource::collection($this->albums->
                          unique('name')
                            ->values()),
            'created_at' => $this->created_at,
            'updated_at' => $this->updated_at,
            'status' => $this->status
        ];
    }
}
