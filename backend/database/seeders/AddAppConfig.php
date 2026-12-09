<?php

namespace Database\Seeders;

use App\Models\Settings;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AddAppConfig extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Settings::insert([
            "spotify_access_token_expire" => 0,
            "spotify_access_token" => "test",
            "app_version" => "1.0.0",
            "app_changelog" => "test",
            "apk_link" => "http://test.apk"
        ]);
    }
}
