<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{

    public function up(): void
    {
       Schema::table('guest_counts', function (Blueprint $table) {


        if (!Schema::hasColumn('guest_counts', 'max_limit')) {
            $table->integer('max_limit')->default(1)->after('count');
        }


        if (!Schema::hasColumn('guest_counts', 'admin_id')) {
            $table->unsignedBigInteger('admin_id')->after('max_limit');

            $table->foreign('admin_id')
                ->references('admin_id')->on('admins')
                ->onDelete('cascade');
        }
    });
    }


    public function down(): void
    {
        Schema::table('guest_counts', function (Blueprint $table) {
        $table->dropColumn('max_limit');
        $table->dropForeign(['admin_id']);
        $table->dropColumn('admin_id');
    });
    }
};
