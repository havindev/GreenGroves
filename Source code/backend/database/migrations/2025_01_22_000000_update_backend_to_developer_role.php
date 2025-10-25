<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Update staff member role from "Backend" to "Developer"
        DB::table('staff_members')
            ->where('role', 'Backend')
            ->update(['role' => 'Developer']);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Reverse the change
        DB::table('staff_members')
            ->where('role', 'Developer')
            ->where('name', 'Hieu Nguyen Tran Trung')
            ->update(['role' => 'Backend']);
    }
};