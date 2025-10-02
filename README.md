# Fullstack Task Management App

A simple task management application built with:

- **Backend**: Laravel (API, JWT Auth, MySQL, File Upload)
- **Frontend**: Next.js (React, TailwindCSS)

---

## 🚀 Features

- User authentication with JWT (Login, Logout, Me)
- Task CRUD (create, list, update, delete)
- Pagination, filtering, and sorting
- File attachments (image/doc/video upload)

---

## 🛠️ Tech Stack

- **Backend**: Laravel 12, MySQL, JWT-Auth
- **Frontend**: Next.js 15+ (App Router), TailwindCSS

---

## ⚙️ Setup Instructions

### 1️⃣ Backend (Laravel)

1. Clone repo & masuk ke folder backend:

   ```bash
   cd backend
   composer install
   cp .env.example .env
   php artisan key:generate
   ```

2. Set konfigurasi .env:

   ```bash
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=transcosmos_technical_test
   DB_USERNAME=root
   DB_PASSWORD=
   JWT_SECRET=your_jwt_secret_here
   ```

3. Jalankan migrasi & seeder:

   ```bash
   php artisan migrate --seed
   ```

4. Generate JWT secret:

   ```bash
   php artisan jwt:secret
   ```

5. Jalankan server:

   ```bash
   php artisan serve
   ```

### 2️⃣ Frontend (Next.js)

1. Masuk ke folder frontend:

   ```bash
   cd frontend
   npm install
   ```

2. Jalankan dev server:

   ```bash
   npm run dev
   ```

## 🔑 API Endpoints

### 🔐 Authentication

- **POST** `/api/auth/login` → Login, returns JWT
- **POST** `/api/auth/logout` → Logout
- **GET** `/api/auth/me` → Get logged-in user

---

### ✅ Tasks

- **GET** `/api/tasks` → List tasks (with filters/sort)
- **POST** `/api/tasks` → Create task
- **PUT** `/api/tasks/{id}` → Update task
- **DELETE** `/api/tasks/{id}` → Delete task

---

### 📎 Attachments

- **POST** `/api/tasks/{id}/attachments` → Upload file
- **GET** `/api/attachments/{id}/download` → Download
- **DELETE** `/api/attachments/{id}` → Delete

---

### 🎥 Demo Video

   ```bash
   https://drive.google.com/drive/folders/1LAyslRB33CdJ3f9KmBXqdQPguxQoGHdr?usp=sharing
   ```

