<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use App\Models\Task;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\TaskAttachment>
 */
class TaskAttachmentFactory extends Factory
{
  public function definition(): array
  {
    return [
      'task_id' => Task::inRandomOrder()->first()?->id ?? 1,
      'file_name' => $this->faker->word() . '.pdf',
      'file_path' => 'uploads/' . $this->faker->uuid() . '.pdf',
      'file_size' => $this->faker->numberBetween(1000, 500000),
      'mime_type' => 'application/pdf',
      'uploaded_at' => now(),
    ];
  }
}
