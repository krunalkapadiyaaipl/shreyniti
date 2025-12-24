<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{

    public function up(): void
    {
        Schema::table('invites', function (Blueprint $table) {
            $table->unsignedBigInteger('invitation_id')->nullable()->after('evt_id');

              $table->foreign('invitation_id')
                ->references('invitation_id')
                ->on('invitations')
                ->onDelete('set null');
        });
    }


    public function down(): void
    {
       Schema::table('invites', function (Blueprint $table) {
            $table->dropForeign(['invitation_id']);
            $table->dropColumn('invitation_id');
        });
    }
};
