<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Task extends Model
{
  use HasFactory;

  protected $fillable = [
    'title',
    'description',
    'status',
    'priority',
    'assigned_user_id',
    'created_by',
    'due_date'
  ];

  // Relasi: task dibuat oleh user
  public function creator(): BelongsTo
  {
    return $this->belongsTo(User::class, 'created_by');
  }

  // Relasi: task di-assign ke user
  public function assignedUser(): BelongsTo
  {
    return $this->belongsTo(User::class, 'assigned_user_id');
  }

  // Relasi: task punya banyak komentar
  public function comments(): HasMany
  {
    return $this->hasMany(TaskComment::class);
  }

  // Relasi: task punya banyak attachment
  public function attachments(): HasMany
  {
    return $this->hasMany(TaskAttachment::class);
  }
}
