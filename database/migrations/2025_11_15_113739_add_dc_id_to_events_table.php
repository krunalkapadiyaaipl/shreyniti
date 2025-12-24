<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{

    public function up(): void
    {
        Schema::table('events', function (Blueprint $table) {
        $table->unsignedBigInteger('dc_id')->nullable()->after('evt_id');

        $table->foreign('dc_id')
              ->references('dc_id')
              ->on('dress_codes')
              ->onDelete('cascade');
    });
    }


    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
        $table->dropForeign(['dc_id']);
        $table->dropColumn('dc_id');
    });
    }
};
