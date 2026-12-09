<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Album;
use App\Models\Artist;
use App\Models\Track;
class Favorite extends Model
{
    public $fillable = [
        'user_id',
        'item_id',
        'item_type',
    ];

    public function item()
    {
        return $this->morphTo();
    }
}
