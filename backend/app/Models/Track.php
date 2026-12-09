<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Track extends Model
{

    protected $fillable = [
        'name',
        'album_id',
        'youtube_id',
        'spotify_id',
        'duration_ms',
        'status'
    ];

    public function findBySpotifyID($spotifyID)
    {
        return $this->where('spotify_id', $spotifyID)->first();
    }

    public function album(): BelongsTo
    {
        return $this->belongsTo(Album::class)->limit(10);
    }

    public function artists(): BelongsToMany 
    {
        return $this->belongsToMany(Artist::class, 'tracks_artists');
    }

    public function favorites()
    {
        return $this->morphMany(Favorite::class, 'item');
    }
}
