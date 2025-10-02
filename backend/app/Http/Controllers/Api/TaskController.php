<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Task;

class TaskController extends Controller
{
  // GET /api/tasks
  public function index(Request $request)
  {
    $query = Task::query();

    // Filtering
    if ($request->has('status')) {
      $query->where('status', $request->status);
    }

    // Sorting
    if ($request->has('sort_by')) {
      $sortBy = $request->sort_by;
      $sortDir = $request->get('sort_dir', 'asc');
      $query->orderBy($sortBy, $sortDir);
    }

    $tasks = $query->paginate(10);

    return response()->json($tasks);
  }

  // POST /api/tasks
  public function store(Request $request)
  {
    $data = $request->validate([
      'title'       => 'required|string|max:255',
      'description' => 'nullable|string',
      'status'      => 'required|in:pending,in_progress,completed,cancelled',
      'priority'    => 'required|in:low,medium,high',
      'assigned_user_id' => 'nullable|exists:users,id',
      'due_date'    => 'nullable|date'
    ]);

    // Tambahkan created_by otomatis dari user yg login
    $data['created_by'] = auth()->id();

    $task = Task::create($data);

    return response()->json([
      'message' => 'Task created successfully',
      'task'    => $task
    ], 201);
  }

  public function show($id)
  {
    $task = Task::with(['assignedUser', 'creator'])->find($id);

    if (!$task) {
      return response()->json(['message' => 'Task not found'], 404);
    }

    return response()->json($task);
  }

  // PUT /api/tasks/{id}
  public function update(Request $request, $id)
  {
    $task = Task::findOrFail($id);

    $data = $request->validate([
      'title'       => 'required|string|max:255',
      'description' => 'nullable|string',
      'status'      => 'required|in:pending,in_progress,completed,cancelled',
      'priority'    => 'required|in:low,medium,high',
      'assigned_user_id' => 'nullable|exists:users,id',
      'due_date'    => 'nullable|date'
    ]);

    // Tambahkan created_by otomatis dari user yg login
    $data['created_by'] = auth()->id();

    $task->update($data);

    return response()->json([
      'message' => 'Task updated successfully',
      'task'    => $task
    ]);
  }

  // DELETE /api/tasks/{id}
  public function destroy($id)
  {
    $task = Task::findOrFail($id);
    $task->delete();

    return response()->json(['message' => 'Task deleted successfully']);
  }
}
