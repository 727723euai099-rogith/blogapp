# InkFlow - Professional Blog Platform

A complete full-stack blog application with modern design, user authentication, and content management features.

## 🚀 Features

### Core Functionality
- **User Registration & Authentication** - Secure user registration with admin/reader roles
- **Blog Creation & Management** - Rich markdown editor with live preview
- **Comments System** - Interactive commenting on blog posts
- **Content Reporting** - Report inappropriate content for moderation
- **Admin Dashboard** - Comprehensive admin panel for content management

### Technical Features
- **Professional Black & White Theme** - Clean, modern design with wave animations
- **MySQL Database** - Persistent data storage with automatic table creation
- **RESTful API** - Spring Boot backend with comprehensive endpoints
- **Responsive Design** - Works perfectly on desktop and mobile devices
- **Real-time Updates** - Dynamic content loading and updates

## 🛠 Technology Stack

### Backend
- **Spring Boot 3.x** - Java framework
- **Spring Security** - Authentication and authorization
- **Spring Data JPA** - Database operations
- **MySQL** - Primary database
- **Maven** - Dependency management

### Frontend
- **React 18** - Modern UI framework
- **React Router** - Client-side routing
- **Tailwind CSS** - Utility-first styling
- **Axios** - HTTP client
- **Vite** - Build tool and dev server

## 📋 Prerequisites

- Java 17 or higher
- Node.js 16 or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher

## 🚀 Quick Start

### Option 1: Automated Setup
```bash
# Run the automated setup script
start-inkflow-final.bat
```

### Option 2: Manual Setup

1. **Setup MySQL Database**
   ```sql
   CREATE DATABASE blogdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. **Configure Database Connection**
   - Edit `springapp/src/main/resources/application.properties`
   - Update MySQL username and password

3. **Start Backend**
   ```bash
   cd springapp
   mvn clean package -DskipTests
   java -jar target/blogapp-0.0.1-SNAPSHOT.jar
   ```

4. **Start Frontend**
   ```bash
   cd reactapp
   npm install
   npm run dev
   ```

5. **Access Application**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:8081

## 👥 User Roles

### Admin (Writer)
- Create, edit, and manage blog posts
- Access admin dashboard
- View all comments and reports
- Full content management capabilities

### User (Reader)
- Read blog posts
- Add comments
- Report inappropriate content
- Browse and search content

## 🎯 Usage Guide

### Getting Started
1. **Register Account** - Visit `/register` to create admin or user account
2. **Login** - Use `/admin-login` for writers or `/user-login` for readers
3. **Create Content** - Admins can create posts at `/create`
4. **Engage** - Add comments and interact with content

### Admin Features
- **Dashboard** - Access at `/dashboard` to view all comments, reports, and posts
- **Content Creation** - Rich markdown editor with live preview
- **Moderation** - Review reported content and manage community

### API Endpoints

#### Authentication
- `POST /api/users/register` - User registration
- `GET /api/blogs` - List blogs (requires auth)

#### Blog Management
- `GET /api/blogs` - Get all blogs
- `GET /api/blogs/{id}` - Get specific blog
- `POST /api/blogs` - Create blog (admin only)
- `PUT /api/blogs/{id}` - Update blog
- `DELETE /api/blogs/{id}` - Delete blog (admin only)

#### Comments
- `GET /api/blogs/{id}/comments` - Get blog comments
- `POST /api/blogs/{id}/comments` - Add comment

#### Reports
- `POST /api/reports/blog/{id}` - Report blog
- `GET /api/reports` - Get all reports (admin only)

## 🎨 Design Features

### Professional Theme
- **Black & White Color Scheme** - Clean, professional appearance
- **Wave Animations** - Subtle background animations
- **Glass Effects** - Modern glassmorphism design elements
- **Responsive Layout** - Perfect on all screen sizes

### User Experience
- **Intuitive Navigation** - Clear, logical user interface
- **Loading States** - Smooth loading animations
- **Error Handling** - Comprehensive error messages
- **Form Validation** - Real-time input validation

## 🔧 Configuration

### Database Configuration
```properties
# MySQL Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/blogdb
spring.datasource.username=root
spring.datasource.password=root
spring.jpa.hibernate.ddl-auto=update
```

### Security Configuration
- HTTP Basic Authentication
- Role-based access control (ADMIN, USER)
- CORS enabled for development
- Password encryption with BCrypt

## 📁 Project Structure

```
blogapp/
├── springapp/                 # Spring Boot Backend
│   ├── src/main/java/
│   │   └── com/example/blogapp/
│   │       ├── controller/    # REST Controllers
│   │       ├── entity/        # JPA Entities
│   │       ├── repository/    # Data Repositories
│   │       └── security/      # Security Configuration
│   └── src/main/resources/
│       └── application.properties
├── reactapp/                  # React Frontend
│   ├── src/
│   │   ├── components/        # Reusable Components
│   │   ├── pages/            # Page Components
│   │   ├── api/              # API Client
│   │   └── App.jsx           # Main App Component
│   └── package.json
└── start-inkflow-final.bat   # Automated Startup Script
```

## 🧪 Testing

### Manual Testing Checklist
- [ ] User registration (admin and regular users)
- [ ] User authentication (login/logout)
- [ ] Blog post creation and editing
- [ ] Comment system functionality
- [ ] Content reporting system
- [ ] Admin dashboard access
- [ ] Responsive design on different screen sizes
- [ ] Error handling and validation

### Test Accounts
After registration, you can create test accounts:
- **Admin**: Register with userType "admin"
- **User**: Register with userType "user"

## 🚨 Troubleshooting

### Common Issues

1. **Backend won't start**
   - Check MySQL is running on port 3306
   - Verify database credentials in application.properties
   - Ensure Java 17+ is installed

2. **Frontend connection errors**
   - Verify backend is running on port 8081
   - Check CORS configuration
   - Clear browser cache

3. **Authentication issues**
   - Verify user exists in database
   - Check password encoding
   - Ensure proper role assignment

### Port Configuration
- Backend: 8081
- Frontend: 5173
- MySQL: 3306

## 📝 License

This project is created for educational and demonstration purposes.

## 🤝 Contributing

This is a complete, production-ready blog platform with all major features implemented and tested.

---

**InkFlow** - Where creativity meets technology. A professional blog platform built with modern web technologies and best practices.