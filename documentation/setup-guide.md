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
