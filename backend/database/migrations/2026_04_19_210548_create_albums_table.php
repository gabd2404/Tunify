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
        Schema::create('albums', function (Blueprint $table) {
            $table->id();
            $table->string("name");
            $table->longText("description");
            $table->longText("poster_image");
            $table->longText("cover_image");
            $table->dateTime("release_date");
            $table->integer("status");
            $table->timestamp('created_at')->useCurrent();
            $table->timestamp('updated_at')
              ->useCurrent()
                ->useCurrentOnUpdate();
            
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('albums');
    }
};
