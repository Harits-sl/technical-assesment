'use client';
import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import Link from 'next/link';

export default function TasksPage() {
  const [tasks, setTasks] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const router = useRouter();
  const token = localStorage.getItem('token');

  const fetchTasks = async () => {
    if (!token) {
      // kalau token tidak ada, redirect ke login
      router.push('/login');
      return;
    }

    try {
      const res = await fetch('http://localhost:8000/api/tasks', {
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
      });

      const data = await res.json();
      if (res.ok) {
        setTasks(data.data); // sesuai format backend Laravel
      } else {
        console.error(data);
      }
    } catch (err) {
      console.error('Error fetching tasks:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleLogout = async () => {
    setError('');

    try {
      const res = await fetch('http://localhost:8000/api/auth/logout', {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
      });

      if (res.ok) {
        // hapus token dari localStorage
        localStorage.removeItem('token');
        // redirect ke login
        window.location.href = '/login';
      } else {
        setError(data.message || 'Terjadi error. Coba lagi.');
      }
    } catch (err) {
      setError(`Terjadi error. Coba lagi.`);
    }
  };

  useEffect(() => {
    fetchTasks();
  }, []);

  return (
    <div className="min-h-screen bg-gray-100 p-6">
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-2xl font-bold">Task List</h1>
        <div className="bg-red-500 rounded text-white">
          <button
            className="p-2 cursor-pointer"
            onClick={handleLogout}
          >
            logout
          </button>
        </div>
      </div>
      {error && <p className="text-red-500 text-sm">{error}</p>}
      <Link href="/task/create">
        <button className="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded mb-2 cursor-pointer">
          + Add Task
        </button>
      </Link>

      {loading ? (
        <p>Loading tasks...</p>
      ) : tasks.length === 0 ? (
        <p className="text-gray-500">No tasks available.</p>
      ) : (
        <ul className="flex flex-col gap-4">
          {tasks.map((task) => (
            <Link
              key={task.id}
              href={`/task/${task.id}`}
            >
              <li className="bg-white p-4 rounded shadow hover:shadow-lg transition">
                <h2 className="font-semibold text-lg">{task.title}</h2>
                <p className="text-gray-600 text-sm">{task.description}</p>
                <div className="flex justify-between mt-2 text-sm">
                  <span
                    className={`px-2 py-1 rounded text-white ${
                      task.status === 'pending'
                        ? 'bg-yellow-500'
                        : task.status === 'in_progress'
                        ? 'bg-blue-500'
                        : 'bg-green-600'
                    }`}
                  >
                    {task.status}
                  </span>
                  <span className="text-gray-500">Due: {task.due_date}</span>
                </div>
              </li>
            </Link>
          ))}
        </ul>
      )}
    </div>
  );
}
