<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('tracks_artists', function (Blueprint $table) {
            $table->bigInteger("track_id", false, true);
            $table->bigInteger("artist_id", false, true);
            $table->timestamps();
            
            //Add to foreign key
            $table->index("track_id");
            $table->foreign("track_id")->references("id")->on("tracks")->onDelete("cascade");
            $table->index("artist_id");
            $table->foreign("artist_id")->references("id")->on("artists")->onDelete("cascade");
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('tracks_artists');
    }
};
