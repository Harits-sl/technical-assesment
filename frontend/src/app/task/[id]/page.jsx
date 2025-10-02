'use client';
import { useEffect, useState } from 'react';
import { useParams, useRouter } from 'next/navigation';
import Link from 'next/link';

export default function TaskDetailPage() {
  const { id } = useParams();
  const router = useRouter();
  const [task, setTask] = useState(null);
  const [loading, setLoading] = useState(true);
  const [file, setFile] = useState(null);

  useEffect(() => {
    const token = localStorage.getItem('token');

    if (!token) {
      window.location.href = '/login';
      return;
    }

    const fetchTask = async () => {
      try {
        const res = await fetch(`http://localhost:8000/api/tasks/${id}`, {
          method: 'GET',
          headers: {
            Authorization: `Bearer ${token}`,
          },
        });

        if (!res.ok) throw new Error('Failed to fetch task');
        const data = await res.json();
        setTask(data);
      } catch (err) {
        console.error(err);
      } finally {
        setLoading(false);
      }
    };

    fetchTask();
  }, [id]);

  const handleDelete = async () => {
    if (!confirm('Are you sure you want to delete this task?')) return;

    const token = localStorage.getItem('token');
    try {
      const res = await fetch(`http://localhost:8000/api/tasks/${id}`, {
        method: 'DELETE',
        headers: {
          Authorization: `Bearer ${token}`,
        },
      });

      if (!res.ok) throw new Error('Failed to delete task');

      if (res.ok) window.location.href = '/'; // balik ke home setelah delete
    } catch (err) {
      console.error(err);
      // alert('Error deleting task');
    }
  };

  // Handle file upload
  const handleUpload = async (e) => {
    e.preventDefault();
    if (!file) return alert('Please select a file first!');

    try {
      const token = localStorage.getItem('token');
      const formData = new FormData();
      formData.append('file', file);

      const res = await fetch(`http://localhost:8000/api/tasks/${id}/attachments`, {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${token}`,
        },
        body: formData,
      });

      if (!res.ok) throw new Error('Upload failed');

      alert('File uploaded successfully!');
      setFile(null);
    } catch (err) {
      console.error(err);
      alert('Upload error!');
    }
  };

  if (loading) return <p className="p-4">Loading...</p>;
  if (!task) return <p className="p-4">Task not found.</p>;

  return (
    <div className="max-w-2xl mx-auto bg-white p-6 rounded shadow">
      <h1 className="text-2xl font-bold mb-4">{task.title}</h1>
      <p className="mb-2">
        <span className="font-semibold">Description:</span> {task.description}
      </p>
      <p className="mb-2">
        <span className="font-semibold">Priority:</span> {task.priority}
      </p>
      <p className="mb-2">
        <span className="font-semibold">Status:</span> {task.status}
      </p>
      <p className="mb-2">
        <span className="font-semibold">Due Date:</span> {task.due_date ?? '-'}
      </p>
      <p className="text-sm text-gray-500">Created by: {task.creator?.name ?? 'Unknown'}</p>
      {/* Upload Form */}
      <form
        onSubmit={handleUpload}
        className="mt-4 space-y-2"
      >
        <input
          type="file"
          onChange={(e) => setFile(e.target.files[0])}
          className="block border p-2 rounded w-full"
        />
        <button
          type="submit"
          className="bg-blue-500 text-white px-4 py-2 rounded"
        >
          Upload Attachment
        </button>
      </form>

      <div className="mt-6 flex gap-3">
        <Link href={`/task/${id}/edit`}>
          <button className="bg-yellow-500 hover:bg-yellow-600 text-white px-4 py-2 rounded">Edit Task</button>
        </Link>
        <button
          onClick={handleDelete}
          className="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded"
        >
          Delete Task
        </button>
      </div>
    </div>
  );
}
