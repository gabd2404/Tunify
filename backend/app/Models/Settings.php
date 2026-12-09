<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Settings extends Model
{
    public $fillable = [
        'spotify_access_token',
        'spotify_access_token_expire',
        'app_version',
        'app_changelog',
        'apk_link'
    ];

    protected $primaryKey = null;
}
