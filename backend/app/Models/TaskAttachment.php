<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class TaskAttachment extends Model
{
  use HasFactory;

  protected $fillable = [
    'task_id',
    'file_name',
    'file_path',
    'file_size',
    'mime_type',
    'uploaded_at'
  ];

  // Relasi: attachment milik task
  public function task(): BelongsTo
  {
    return $this->belongsTo(Task::class);
  }
}
