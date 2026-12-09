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
        Schema::create('tracks', function (Blueprint $table) {
            $table->id();
            $table->bigInteger("album_id", false, true);
            $table->string("name");
            $table->string("youtube_id");
            $table->integer("status");
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')
              ->useCurrent()
                ->useCurrentOnUpdate();

            //Add to foreign key
            $table->index("album_id");
            $table->foreign("album_id")->references("id")->on("albums")->onDelete("cascade");
        }); 
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('tracks');
    }
};
