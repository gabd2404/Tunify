<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class Genre extends Model
{
    public function artists(): BelongsToMany
    {
       return $this->belongsToMany(Artists::class, 'artists_genres');
    }

}
