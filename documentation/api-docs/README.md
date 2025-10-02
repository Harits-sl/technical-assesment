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
