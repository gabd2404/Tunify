<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Artist extends Model
{
    public $timestamps = true;
    protected $fillable = [
        'name',
        'description',
        'poster_image',
        'cover_image',
        'spotify_id',
        'status'
    ];
    
    public function findBySpotifyID($spotifyID)
    {
        return $this->where('spotify_id', $spotifyID)->first();
    }

    public function genres(): BelongsToMany
    {
       return $this->belongsToMany(Genre::class, 'artists_genres');
    }

    public function albums(): BelongsToMany
    {
       return $this
            ->belongsToMany(Album::class, 'albums_artists');
    }

    public function tracks(): BelongsToMany 
    {
        return $this->
               belongsToMany(Track::class, 'tracks_artists')->
                 with('album')
                  ->limit(10)
                    ->distinct();
    }

    public function favorites()
    {
        return $this->morphMany(Favorite::class, 'item');
    }
}
