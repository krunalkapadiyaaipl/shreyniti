<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('invites', function (Blueprint $table) {
            $table->id('inv_id');


            $table->unsignedBigInteger('guest_id');
            $table->unsignedBigInteger('evt_id');

            $table->json('need')->nullable()->comment('Selected needs (multiple checkboxes)');

            $table->tinyInteger('status')->default(0)->comment('0 = pending, 1 = yes, 2 = no');

            $table->timestamps();

            $table->foreign('guest_id')->references('guest_id')->on('guests')->onDelete('cascade');
            $table->foreign('evt_id')->references('evt_id')->on('events')->onDelete('cascade');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('invites');
    }
};
