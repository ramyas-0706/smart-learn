# 🎓 Smart Learning Platform - Professional LMS

A modern, production-ready Learning Management System (LMS) built with Express.js and MongoDB. Perfect for educational institutions, corporations, and online course providers.

## ✨ Key Features

### 🔐 Security & Production-Ready
- **Helmet.js** - HTTP security headers protection
- **JWT Authentication** - Secure token-based authentication
- **Password Hashing** - bcryptjs with salt rounds
- **CORS Configuration** - Flexible cross-origin resource sharing
- **Request Logging** - Timestamp tracking for all API calls
- **Error Handling** - Professional error responses with proper status codes
- **Graceful Shutdown** - Clean server termination with resource cleanup

### 📚 Core Features
- **User Management** - Registration, login, profile management
- **Course Management** - Full CRUD operations with instructor support
- **Progress Tracking** - Real-time student progress monitoring
- **Student Enrollment** - Course registration and management
- **Role-Based Access** - Student and instructor roles

### 📊 API Features
- **Health Checks** - Server status monitoring endpoints
- **Version Tracking** - API version information
- **Structured Responses** - Consistent JSON response format
- **Comprehensive Logging** - Request/response tracking
- **Pagination Support** - Large dataset handling

### 🎨 Professional Dashboard
- **Modern UI Design** - Clean, professional interface
- **Responsive Layout** - Mobile-friendly design
- **Real-time Statistics** - Learning metrics display
- **Progress Visualization** - Visual progress bars
- **Achievement System** - Gamification elements
- **Animated Components** - Smooth transitions and effects

## 🚀 Quick Start

### Prerequisites
```bash
- Node.js 14.0+ 
- MongoDB 4.4+
- npm or yarn
```

### Installation
```bash
# 1. Navigate to project
cd smart-learning

# 2. Install dependencies
npm install

# 3. Create environment file
cp .env.example .env

# 4. Configure .env with your settings
# - MONGO_URI: Your MongoDB connection string
# - JWT_SECRET: Your JWT secret key
# - NODE_ENV: development or production

# 5. Start the server
npm start
```

### Access the Application
- **Dashboard**: http://localhost:5000/dashboard.html
- **API Base**: http://localhost:5000/api
- **Health Check**: http://localhost:5000/api/health

## 📋 API Documentation

### Authentication Endpoints
```
POST /api/users/register          - Register new user
POST /api/users/login             - User login (returns JWT)
GET  /api/users/profile           - Get user profile (protected)
PUT  /api/users/:id               - Update profile (protected)
```

### Course Endpoints
```
GET    /api/courses               - Get all courses
GET    /api/courses/:id           - Get course details
POST   /api/courses               - Create course (protected)
PUT    /api/courses/:id           - Update course (protected)
DELETE /api/courses/:id           - Delete course (protected)
GET    /api/courses/:id/students  - Get enrolled students (protected)
POST   /api/courses/:id/enroll    - Enroll in course (protected)
```

### System Endpoints
```
GET /api/health                   - Server health status
GET /api/version                  - API version information
```

## 📝 Example Requests

### Register a User
```bash
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "SecurePass123!"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "SecurePass123!"
  }'
```

### Get All Courses
```bash
curl http://localhost:5000/api/courses
```

### Create a Course (requires auth)
```bash
curl -X POST http://localhost:5000/api/courses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Advanced JavaScript",
    "description": "Master modern JavaScript",
    "category": "Programming",
    "level": "Advanced",
    "duration": "8 weeks",
    "price": 99.99
  }'
```

## 📂 Project Structure
```
smart-learning/
│
├── models/                    # Database schemas
│   ├── user.js               # User model
│   └── course.js             # Course model
│
├── routes/                    # API endpoints
│   ├── userRoutes.js         # User endpoints
│   └── courseRoutes.js       # Course endpoints
│
├── middleware/                # Custom middleware
│   └── auth.js               # JWT authentication
│
├── public/                    # Frontend files
│   ├── index.html            # Landing page
│   └── dashboard.html        # Student dashboard
│
├── Untitled-1.js             # Main server file
├── package.json              # Dependencies
├── .env.example              # Environment template
├── API_DOCUMENTATION.md      # Full API docs
└── README.md                 # This file
```

## 🔧 Configuration

### Environment Variables
Create a `.env` file from `.env.example`:

```env
# Database
MONGO_URI=mongodb://localhost:27017/smart-learning

# Server
PORT=5000
NODE_ENV=development

# Security
JWT_SECRET=your_secure_secret_key_here
CORS_ORIGIN=*

# API
API_VERSION=1.0.0
API_PREFIX=/api
```

## 🏗️ Architecture

### Technology Stack
- **Backend**: Express.js
- **Database**: MongoDB with Mongoose ODM
- **Authentication**: JWT (JSON Web Tokens)
- **Security**: Helmet.js, CORS, bcryptjs
- **Frontend**: Vanilla JavaScript with responsive CSS

### Request Flow
```
Request → CORS Middleware → Helmet Security → Auth (if needed) → Route Handler → Database → Response
```

## 🔒 Security Features

✅ HTTP Security Headers (Helmet)
✅ CORS Protection with validation
✅ JWT-based authentication
✅ Password hashing with bcryptjs
✅ Input validation
✅ Error handling without data leakage
✅ Secure error responses

## 📈 Performance Considerations

- MongoDB indexing on frequently queried fields
- Request validation to prevent invalid data
- Proper error handling to avoid crashes
- Configurable CORS for production
- Graceful shutdown for resource cleanup

## 🚀 Deployment Guide

### Heroku Deployment
```bash
heroku login
heroku create your-app-name
git push heroku main
```

### Environment Setup
1. Set NODE_ENV to "production"
2. Use strong JWT_SECRET
3. Configure MongoDB Atlas
4. Enable HTTPS
5. Set proper CORS origin

### Production Checklist
- [ ] NODE_ENV=production
- [ ] Strong JWT_SECRET configured
- [ ] MongoDB production instance
- [ ] CORS origin configured
- [ ] Error logging activated
- [ ] Rate limiting enabled
- [ ] HTTPS enforced
- [ ] Monitoring/alerting setup

## 🐛 Troubleshooting

### MongoDB Connection Issues
```bash
# Check MongoDB is running
mongod

# Verify MONGO_URI in .env
cat .env
```

### Port Already in Use
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :5000
kill -9 <PID>
```

### Missing Dependencies
```bash
npm install
npm install helmet  # If missing
```

## 📚 Additional Resources

- [Express.js Documentation](https://expressjs.com/)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [JWT Documentation](https://jwt.io/)
- [Helmet.js Documentation](https://helmetjs.github.io/)

## 🤝 Contributing

1. Create a feature branch
2. Commit your changes
3. Push to the branch
4. Create a Pull Request

## 📄 License

MIT License - Free for personal and commercial use

## 🎯 Roadmap

- [ ] Email notifications
- [ ] Video streaming integration
- [ ] Assignment submission system
- [ ] Grade management
- [ ] Forum/discussion board
- [ ] Live class meetings
- [ ] Mobile app
- [ ] Advanced analytics

## 📞 Support & Contact

- **Issues**: Create a GitHub issue
- **Email**: support@smartlearning.com
- **Documentation**: See API_DOCUMENTATION.md

---

**Version**: 1.0.0  
**Status**: ✅ Production Ready  
**Last Updated**: April 13, 2026

Built with ❤️ for educators and learners worldwide.

## Environment Variables

Create a `.env` file with:
```
MONGO_URI=mongodb://localhost:27017/smart-learning
JWT_SECRET=supersecretkey
```

## Running the Server

```bash
node server.js
```

Server runs on **http://localhost:5000**

---

## API Endpoints

### User Routes (`/api/users`)

#### 1. Register User
- **POST** `/api/users/register`
- **Body:**
  ```json
  {
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }
  ```
- **Response:** `"User registered successfully"`

#### 2. Login User
- **POST** `/api/users/login`
- **Body:**
  ```json
  {
    "email": "john@example.com",
    "password": "password123"
  }
  ```
- **Response:**
  ```json
  {
    "token": "JWT_TOKEN_HERE",
    "user": {
      "id": "user_id",
      "name": "John Doe",
      "role": "student"
    }
  }
  ```

#### 3. Get User Profile (Protected)
- **GET** `/api/users/profile`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Response:** User profile without password

#### 4. Update User Profile (Protected)
- **PUT** `/api/users/profile`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Body:**
  ```json
  {
    "name": "Jane Doe",
    "email": "jane@example.com"
  }
  ```
- **Response:** `"Profile updated successfully"`

#### 5. Change Password (Protected)
- **PUT** `/api/users/change-password`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Body:**
  ```json
  {
    "oldPassword": "password123",
    "newPassword": "newpassword123"
  }
  ```
- **Response:** `"Password changed successfully"`

---

### Course Routes (`/api/courses`)

#### 1. Get All Courses
- **GET** `/api/courses`
- **Response:** Array of all courses

#### 2. Get Course by ID
- **GET** `/api/courses/:id`
- **Response:** Course details with instructor and enrolled students

#### 3. Create Course (Protected)
- **POST** `/api/courses`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Body:**
  ```json
  {
    "title": "JavaScript Basics",
    "description": "Learn JavaScript from scratch",
    "category": "Programming",
    "level": "beginner",
    "duration": 40,
    "price": 49.99,
    "image": "image_url"
  }
  ```
- **Response:** `"Course created successfully"`

#### 4. Update Course (Protected - Instructor Only)
- **PUT** `/api/courses/:id`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Body:** Any course fields to update
- **Response:** `"Course updated successfully"`

#### 5. Delete Course (Protected - Instructor Only)
- **DELETE** `/api/courses/:id`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Response:** `"Course deleted successfully"`

#### 6. Enroll in Course (Protected)
- **POST** `/api/courses/:id/enroll`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Response:** `"Enrolled successfully"`

#### 7. Add Review to Course (Protected)
- **POST** `/api/courses/:id/review`
- **Headers:** `Authorization: Bearer JWT_TOKEN`
- **Body:**
  ```json
  {
    "rating": 5,
    "comment": "Great course!"
  }
  ```
- **Response:** `"Review added successfully"`

---

## Project Structure

```
smart-learning/
├── models/
│   ├── user.js           # User schema
│   └── course.js         # Course schema
├── routes/
│   ├── userRoutes.js     # User endpoints
│   └── courseRoutes.js   # Course endpoints
├── middleware/
│   └── auth.js           # JWT verification middleware
├── server.js             # Main server file
├── .env                  # Environment variables
└── package.json          # Dependencies
```

---

## Technologies Used

- **Node.js** - JavaScript runtime
- **Express** - Web framework
- **MongoDB** - Database (with Mongoose ODM)
- **JWT** - Authentication tokens
- **bcryptjs** - Password hashing
- **CORS** - Cross-origin requests

---

## Error Handling

All endpoints return appropriate HTTP status codes:
- `200` - Success
- `400` - Bad request / Validation error
- `401` - Unauthorized (missing token)
- `403` - Forbidden (permission denied)
- `404` - Not found
- `500` - Server error

---

## Testing

Use Postman, ThunderClient, or curl to test endpoints:

```bash
# Register
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","password":"password123"}'

# Login
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@example.com","password":"password123"}'

# Get profile
curl -X GET http://localhost:5000/api/users/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## License

MIT
