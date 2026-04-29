# Smart Learning Platform - Professional API Documentation

## 🚀 Overview
Smart Learning is a professional Learning Management System (LMS) platform built with Express.js, MongoDB, and modern web technologies. It provides a comprehensive solution for online education with user management, course management, and progress tracking.

## ✨ Features Added

### Backend Features
- ✅ **Express.js Server** - Production-ready Express server with professional middleware
- ✅ **Security Helmet** - HTTP headers security protection
- ✅ **CORS Support** - Configurable Cross-Origin Resource Sharing
- ✅ **Request Logging** - Timestamp and method logging for all requests
- ✅ **Error Handling** - Global error handling middleware with proper status codes
- ✅ **Health Checks** - API health and version endpoints
- ✅ **MongoDB Integration** - Mongoose ODM for database operations
- ✅ **User Authentication** - JWT-based authentication system
- ✅ **Course Management** - Full CRUD operations for courses
- ✅ **Graceful Shutdown** - Proper server shutdown handling

### Frontend Features
- ✅ **Professional Dashboard** - Modern, responsive dashboard design
- ✅ **Course Progress Tracking** - Visual progress bars and completion statistics
- ✅ **Achievement System** - Badges and accomplishment tracking
- ✅ **Statistics Display** - Learning metrics and rankings
- ✅ **Responsive Design** - Mobile-friendly interface
- ✅ **Smooth Animations** - Professional UI transitions

## 📋 API Endpoints

### Health & Status
```
GET /api/health          → Server health check
GET /api/version         → API version information
```

### User Management
```
POST   /api/users/register       → Register new user
POST   /api/users/login          → User login
GET    /api/users/profile        → Get user profile (protected)
PUT    /api/users/:id            → Update user profile (protected)
DELETE /api/users/:id            → Delete user account (protected)
```

### Course Management
```
GET    /api/courses              → Get all courses
GET    /api/courses/:id          → Get single course
POST   /api/courses              → Create course (protected)
PUT    /api/courses/:id          → Update course (protected)
DELETE /api/courses/:id          → Delete course (protected)
GET    /api/courses/:id/students → Get course students (protected)
POST   /api/courses/:id/enroll   → Enroll in course (protected)
```

## 🛠️ Installation & Setup

### Prerequisites
- Node.js 14.0 or higher
- MongoDB 4.4 or higher
- npm or yarn package manager

### Step 1: Install Dependencies
```bash
npm install
```

### Step 2: Configure Environment
```bash
# Copy the example env file
cp .env.example .env

# Edit .env with your configuration
# - Set MONGO_URI to your MongoDB connection string
# - Set JWT_SECRET to a secure random string
# - Configure other variables as needed
```

### Step 3: Install Additional Security Package
```bash
npm install helmet
```

### Step 4: Start the Server
```bash
# Development mode
npm start

# Or with nodemon for auto-reload
npm install --save-dev nodemon
npx nodemon Untitled-1.js
```

The server will start on `http://localhost:5000`

## 📖 Usage Examples

### Register a New User
```bash
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "secure_password_123"
  }'
```

### Login User
```bash
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "secure_password_123"
  }'
```

### Get All Courses
```bash
curl http://localhost:5000/api/courses
```

### Create a Course (requires auth token)
```bash
curl -X POST http://localhost:5000/api/courses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Advanced JavaScript",
    "description": "Master JavaScript fundamentals",
    "category": "Programming",
    "level": "Intermediate",
    "duration": "8 weeks",
    "price": 99.99
  }'
```

## 🗂️ Project Structure
```
smart-learning/
├── models/               # MongoDB models
│   ├── user.js          # User schema
│   └── course.js        # Course schema
├── routes/              # API routes
│   ├── userRoutes.js    # User endpoints
│   └── courseRoutes.js  # Course endpoints
├── middleware/          # Custom middleware
│   └── auth.js          # JWT authentication
├── public/              # Frontend files
│   ├── index.html       # Landing page
│   └── dashboard.html   # User dashboard
├── Untitled-1.js        # Main server file
├── package.json         # Dependencies
├── .env.example         # Environment template
└── README.md            # Documentation
```

## 🔒 Security Features
- **Helmet.js** - Sets HTTP security headers
- **CORS Protection** - Configurable cross-origin access
- **JWT Authentication** - Secure token-based auth
- **Password Hashing** - bcryptjs for secure passwords
- **Input Validation** - Request data validation
- **Error Handling** - Prevents information leakage

## 📊 Database Schema

### User Model
```javascript
{
  name: String,
  email: String (unique),
  password: String (hashed),
  role: String, // 'student' | 'instructor'
  profile: Object,
  enrolledCourses: [ObjectId],
  createdAt: Date,
  updatedAt: Date
}
```

### Course Model
```javascript
{
  title: String,
  description: String,
  category: String,
  level: String, // 'Beginner' | 'Intermediate' | 'Advanced'
  duration: String,
  price: Number,
  image: String,
  instructor: ObjectId,
  students: [ObjectId],
  lessons: [Object],
  createdAt: Date,
  updatedAt: Date
}
```

## 🚀 Deployment

### Production Checklist
- [ ] Set `NODE_ENV=production`
- [ ] Use strong JWT_SECRET
- [ ] Configure CORS_ORIGIN properly
- [ ] Set up MongoDB Atlas or production DB
- [ ] Enable HTTPS
- [ ] Set up environment variables securely
- [ ] Configure rate limiting
- [ ] Set up monitoring and logging
- [ ] Use process manager (PM2, StrongLoop)

### Deploy to Heroku
```bash
# Install Heroku CLI, then:
heroku login
heroku create your-app-name
git push heroku main
```

### Deploy to DigitalOcean
```bash
# Follow DigitalOcean App Platform setup
# Configure environment variables in dashboard
# Deploy from GitHub integration
```

## 🐛 Troubleshooting

### MongoDB Connection Issues
- Verify MongoDB is running: `mongod`
- Check MONGO_URI in .env
- Ensure MongoDB credentials are correct

### Port Already in Use
```bash
# Kill process on port 5000
# Windows: taskkill /PID <PID> /F
# Mac/Linux: lsof -ti:5000 | xargs kill -9
```

### Missing Dependencies
```bash
npm install
npm install helmet  # Install missing security package
```

## 📈 Performance Tips
- Use database indexes
- Implement caching with Redis
- Enable gzip compression
- Optimize MongoDB queries
- Use CDN for static files
- Implement pagination for large datasets

## 🤝 Contributing
1. Create a feature branch
2. Commit your changes
3. Push to the branch
4. Create a Pull Request

## 📝 License
MIT License - feel free to use in your projects

## 📞 Support
For issues and questions:
- GitHub Issues: [Create an issue]
- Email: support@smartlearning.com
- Documentation: [Full Docs]

---

**Last Update:** April 13, 2026  
**Version:** 1.0.0  
**Status:** Production Ready ✅
