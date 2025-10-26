# InkFlow Blog Application - Complete Setup Guide

## Prerequisites

1. **Java 17+** - Download from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://openjdk.org/)
2. **Node.js 18+** - Download from [nodejs.org](https://nodejs.org/)
3. **MySQL 8.0+** - Download from [MySQL](https://dev.mysql.com/downloads/mysql/)
4. **Maven** - Usually comes with Java IDEs or download from [maven.apache.org](https://maven.apache.org/)

## Quick Start (Automated)

1. **Run the complete setup:**
   ```bash
   start-inkflow.bat
   ```
   This will start both backend and frontend automatically.

## Manual Setup

### Database Setup

1. **Install and start MySQL**
2. **Create database** (optional - app will auto-create):
   ```sql
   CREATE DATABASE blogdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
3. **Update credentials** in `springapp/src/main/resources/application.properties`:
   ```properties
   spring.datasource.username=your_mysql_username
   spring.datasource.password=your_mysql_password
   ```

### Backend Setup

1. **Navigate to backend:**
   ```bash
   cd springapp
   ```

2. **Build and run:**
   ```bash
   mvn clean package -DskipTests
   java -jar target/blogapp-0.0.1-SNAPSHOT.jar
   ```

   Or use the script:
   ```bash
   start-backend.bat
   ```

### Frontend Setup

1. **Navigate to frontend:**
   ```bash
   cd reactapp
   ```

2. **Install dependencies and run:**
   ```bash
   npm install
   npm run dev
   ```

   Or use the script:
   ```bash
   start-frontend.bat
   ```

## Access the Application

- **Frontend:** http://localhost:5173
- **Backend API:** http://localhost:8080
- **MySQL Database:** localhost:3306/blogdb

## Login Credentials

### Writer Portal (Admin)
- **Username:** admin
- **Password:** adminpass
- **Permissions:** Create, edit, delete blogs

### Reader Portal (User)
- **Username:** user
- **Password:** password
- **Permissions:** Read blogs, add comments, report content

## Features

✅ **Blog Management**
- Create, read, update, delete blogs
- Markdown content support
- Author attribution

✅ **Comment System**
- Add comments to blogs
- View all comments per blog

✅ **Content Moderation**
- Report inappropriate content
- Admin can view reports

✅ **User Authentication**
- Dual login system (Admin/User)
- Role-based access control

✅ **Database Integration**
- MySQL database with auto-table creation
- Persistent data storage

## API Endpoints

### Blogs
- `GET /api/blogs` - List all blogs (paginated)
- `POST /api/blogs` - Create new blog
- `GET /api/blogs/{id}` - Get specific blog
- `PUT /api/blogs/{id}` - Update blog
- `DELETE /api/blogs/{id}` - Delete blog (Admin only)

### Comments
- `GET /api/blogs/{blogId}/comments` - Get blog comments
- `POST /api/blogs/{blogId}/comments` - Add comment

### Reports
- `POST /api/reports/blog/{blogId}` - Report a blog
- `GET /api/reports` - List all reports (Admin only)

## Troubleshooting

### Backend Issues
- **Port 8080 in use:** Kill existing processes or change port in `application.properties`
- **MySQL connection failed:** Check MySQL service is running and credentials are correct
- **Build failed:** Ensure Java 17+ and Maven are installed

### Frontend Issues
- **Port 5173 in use:** Vite will automatically use next available port
- **API connection failed:** Ensure backend is running on port 8080
- **Login failed:** Check network connection and backend status

### Database Issues
- **Tables not created:** Check MySQL permissions and database exists
- **Connection refused:** Verify MySQL service is running
- **Authentication failed:** Update username/password in application.properties

## Development Notes

- **CORS:** Configured for localhost ports 3000, 5173-5177
- **Security:** HTTP Basic Auth (development only)
- **Database:** Auto-creates tables via Hibernate DDL
- **Hot Reload:** Frontend supports hot reload, backend requires restart for changes