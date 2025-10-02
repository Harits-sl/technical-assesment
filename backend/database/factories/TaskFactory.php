<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use App\Models\User;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Task>
 */
class TaskFactory extends Factory
{
  public function definition(): array
  {
    return [
      'title' => $this->faker->sentence(3),
      'description' => $this->faker->paragraph(),
      'status' => $this->faker->randomElement(['pending', 'in_progress', 'completed', 'cancelled']),
      'priority' => $this->faker->randomElement(['low', 'medium', 'high']),
      'assigned_user_id' => User::inRandomOrder()->first()?->id ?? 1,
      'created_by' => 1, // default admin
      'due_date' => $this->faker->dateTimeBetween('now', '+1 month'),
    ];
  }
}
