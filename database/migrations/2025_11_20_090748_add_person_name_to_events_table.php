<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{

    public function up(): void
    {
         Schema::table('events', function (Blueprint $table) {
        $table->integer('person_name')->nullable();
        });
    }


    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
        $table->dropColumn('person_name');
    });
    }
};
