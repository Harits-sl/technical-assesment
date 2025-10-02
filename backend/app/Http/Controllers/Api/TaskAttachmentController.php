<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\TaskAttachment;
use App\Models\Task;
use Illuminate\Support\Facades\Storage;

class TaskAttachmentController extends Controller
{
  // POST /api/tasks/{id}/attachments
  public function store(Request $request, $id)
  {
    $task = Task::findOrFail($id);

    $request->validate([
      'files.*' => 'required|file|max:51200|mimetypes:image/jpeg,image/png,application/pdf,video/mp4', // max 50MB
    ]);

    $uploadedFiles = [];

    foreach ($request->file('files', []) as $file) {
      $path = $file->store('attachments', 'private');

      $attachment = TaskAttachment::create([
        'task_id'   => $task->id,
        'file_name' => $file->getClientOriginalName(),
        'file_path' => $path,
        'file_size' => $file->getSize(),
        'mime_type' => $file->getClientMimeType(),
        'uploaded_at' => now()
      ]);

      $uploadedFiles[] = $attachment;
    }

    return response()->json([
      'message'    => 'File uploaded successfully',
      'attachment' => $uploadedFiles
    ], 201);
  }

  // GET /api/attachments/{id}/download
  public function download($id)
  {
    $attachment = TaskAttachment::findOrFail($id);

    if (!Storage::disk('private')->exists($attachment->file_path)) {
      return response()->json(['error' => 'File not found'], 404);
    }

    return Storage::disk('private')->download($attachment->file_path, $attachment->file_name);
  }

  // DELETE /api/attachments/{id}
  public function destroy($id)
  {
    $attachment = TaskAttachment::findOrFail($id);

    Storage::disk('public')->delete($attachment->file_path);
    $attachment->delete();

    return response()->json(['message' => 'Attachment deleted successfully']);
  }
}
