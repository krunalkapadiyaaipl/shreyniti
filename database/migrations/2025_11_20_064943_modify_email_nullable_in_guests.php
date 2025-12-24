<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    
    public function up(): void
    {
       Schema::table('guests', function (Blueprint $table) {

        $table->dropUnique('guests_email_unique');


        $table->string('email')->nullable()->change();
    });

    Schema::table('guests', function (Blueprint $table) {

        $table->unique('email', 'guests_email_unique');
    });
    }


    public function down(): void
    {
        Schema::table('guests', function (Blueprint $table) {
        $table->dropUnique('guests_email_unique');
        $table->string('email')->nullable(false)->change();
        $table->unique('email', 'guests_email_unique');
    });
    }
};
