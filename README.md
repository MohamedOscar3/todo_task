# Todo Task Application

A full-stack todo application with drag-and-drop functionality and user authentication.

## 🚀 Project Overview

This project is a modern task management application built with:

- Frontend: React/Next.js
- Backend: Laravel
- Database: MySQL

The application allows users to create, organize, and track tasks across different stages (backlog, in progress, review, completed).

## 📂 Repository Structure

This repository contains:

- `/front` - Frontend application built with React/Next.js
- `/back` - Backend API built with Laravel
- `/task_queries.sql` - SQL queries for database operations
- `/ATS` - Architecture diagrams and design documents

## 🔗 Live Demo Links

- **Frontend Application**: [https://twice-m.work.gd/dashboard](https://twice-m.work.gd/dashboard)
- **Backend API**: [https://backend.twice-m.work.gd/](https://backend.twice-m.work.gd/)
- **API Documentation**: [https://backend.twice-m.work.gd/docs](https://backend.twice-m.work.gd/docs)
- **Developer Documentation**: [https://backend.twice-m.work.gd/developer-docs](https://backend.twice-m.work.gd/developer-docs)

## 🛠️ Setup Instructions

### Prerequisites

- PHP 8.3+
- Composer
- Node.js 18+
- npm or yarn
- MySQL 9.3+

### Backend Setup

1. Navigate to the backend directory:

   ```
   cd back
   ```

2. Install PHP dependencies:

   ```
   composer install
   ```

3. Copy the environment file and configure your database:

   ```
   cp .env.example .env
   ```

4. Generate application key:

   ```
   php artisan key:generate
   ```

5. Run migrations and seed the database:

   ```
   php artisan migrate --seed
   ```

6. Start the development server:
   ```
   php artisan serve
   ```

### Frontend Setup

1. Navigate to the frontend directory:

   ```
   cd front
   ```

2. Install JavaScript dependencies:

   ```
   npm install
   ```

3. Configure environment variables:

   ```
   cp .env.example .env.local
   ```

4. Start the development server:
   ```
   npm run dev
   ```

## 📊 Database Queries

The file `task_queries.sql` contains optimized SQL queries for common operations:

1. Retrieving tasks for a specific user and stage
2. Counting tasks in each stage
3. Listing all tasks with related user information using JOINs

## 📝 API Documentation

The API documentation is available at [https://backend.twice-m.work.gd/docs](https://backend.twice-m.work.gd/docs), which provides detailed information about all available endpoints, request/response formats, and authentication requirements.

## 🧪 Testing

### Backend Tests

```
cd back
php artisan test
```

## 📦 Submodules

This repository uses Git submodules to manage the frontend and backend codebases:

- Frontend Repository: [https://github.com/MohamedOscar3/todolist-fron](https://github.com/MohamedOscar3/todolist-fron)
- Backend Repository: [https://github.com/MohamedOscar3/todolist-back](https://github.com/MohamedOscar3/todolist-back)

To clone the repository with all submodules:

```
git clone --recurse-submodules https://github.com/MohamedOscar3/todo-task.git
```

To update submodules after cloning:

```
git submodule update --init --recursive
```

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
