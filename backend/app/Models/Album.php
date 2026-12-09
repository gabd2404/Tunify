<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Album extends Model
{
    public $timestamps = true;
    protected $fillable = [
        'name',
        'description',
        'poster_image',
        'cover_image',
        'release_date',
        'spotify_id',
        'status'
    ];
    
    public function findBySpotifyID($spotifyID) 
    {
        return $this->where('spotify_id', $spotifyID)->first();
    }

    public function artists(): BelongsToMany
    {
       return $this
            ->belongsToMany(Artist::class, 'albums_artists')
                ->limit(10)
                  ->distinct();;
    }

    public function tracks(): HasMany
    {
       return $this->hasMany(Track::class)->with('album')
                ->limit(10)
                  ->distinct();
    }

    public function favorites()
    {
        return $this->morphMany(Favorite::class, 'item');
    }
}
