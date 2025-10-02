<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Task;
use App\Models\TaskComment;
use App\Models\TaskAttachment;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Buat 5 user (1 admin + 4 user biasa)
        User::factory()->create([
            'name' => 'Admin User',
            'email' => 'admin@example.com',
            'role' => 'admin',
        ]);

        User::factory(4)->create();

        // Buat 15 tasks
        Task::factory(15)->create();

        // Buat 10 comments
        TaskComment::factory(10)->create();

        // Buat 5 attachments
        TaskAttachment::factory(5)->create();
    }
}
