<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;


return new class extends Migration {
    public function up()
    {
        Schema::create('temp_files', function (Blueprint $table) {
            $table->id();
            $table->uuid('uuid')->unique();
            $table->string('filename');
            $table->string('mime', 50);
            $table->string('hash', 128);
            $table->unsignedBigInteger('size');
            $table->string('disk')->default('temp');
            $table->string('path');
            $table->boolean('used')->default(false);
            $table->timestamps();
        });
    }


    public function down()
    {
        Schema::dropIfExists('temp_files');
    }
};
