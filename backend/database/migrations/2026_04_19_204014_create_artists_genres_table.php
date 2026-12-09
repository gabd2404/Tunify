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
        Schema::create('artists_genres', function (Blueprint $table) {
            $table->bigInteger("genre_id", false, true);
            $table->bigInteger("artist_id", false, true);

            //Add Foreign keys
            $table->index("genre_id");
            $table->foreign("genre_id")->references("id")->on("genres")->onDelete("cascade");
            $table->index("artist_id");
            $table->foreign("artist_id")->references("id")->on("artists")->onDelete("cascade");
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('artists_genres');
    }
};
