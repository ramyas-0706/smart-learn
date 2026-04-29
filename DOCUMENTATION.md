# 🎓 Smart Learning - Professional LMS Platform

A complete, production-ready Learning Management System with a modern, professional interface and comprehensive features.

## 🚀 Features

### Student Features
- 📚 **Browse Courses** - Search and filter courses by level and category
- ✓ **Enroll in Courses** - Join courses and track your learning progress
- 📊 **Dashboard** - View statistics: enrolled courses, credits, hours, completion rate
- 🏆 **Certificates** - Display earned certificates from completed courses
- 👤 **Profile Management** - Update profile information and change password
- ⚙️ **Settings** - Customize notification preferences
- 🔐 **Security** - JWT-based authentication with secure password hashing

### Instructor Features
- ➕ **Create Courses** - Publish new courses with detailed information
- 📖 **Manage Courses** - Edit and organize your created courses
- 📈 **Analytics Dashboard** - Track student enrollment, ratings, and revenue
- ⭐ **Reviews & Ratings** - View student reviews and course ratings
- 💰 **Revenue Tracking** - Monitor course sales and earnings

### Professional UI/UX
- 🎨 **Modern Design** - Clean, professional interface with gradient backgrounds
- 📱 **Responsive Layout** - Fully responsive on mobile, tablet, and desktop
- 🌙 **Smart Navigation** - Easy-to-use sidebar with categorized menu items
- ⚡ **Smooth Animations** - Polished transitions and hover effects
- 🎯 **Intuitive Forms** - User-friendly course creation and profile forms
- 📊 **Visual Statistics** - Beautiful stat cards with color-coded categories

## 📋 Project Structure

```
smart-learning/
├── public/
│   └── index.html              # Single-page application frontend
├── models/
│   ├── user.js                 # User schema (name, email, password, role)
│   └── course.js               # Course schema with reviews and ratings
├── routes/
│   ├── userRoutes.js           # User authentication & profile endpoints
│   └── courseRoutes.js         # Course CRUD & enrollment endpoints
├── middleware/
│   └── auth.js                 # JWT authentication middleware
├── server.js                   # Express server configuration
├── package.json                # Dependencies
├── .env                        # Environment variables
└── README.md                   # This file
```

## 🛠️ Installation & Setup

### Prerequisites
- Node.js (v14+)
- MongoDB (local or cloud)
- npm or yarn

### Steps

1. **Clone/Navigate to Project**
```bash
cd smart-learning
```

2. **Install Dependencies**
```bash
npm install
```

3. **Configure Environment**
Create `.env` file:
```
MONGO_URI=mongodb://localhost:27017/smart-learning
JWT_SECRET=supersecretkey
```

4. **Start Server**
```bash
node server.js
```

5. **Access Application**
Open browser: **http://localhost:5000**

## 📡 API Endpoints

### Authentication & Users

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/users/register` | ❌ | Register new user |
| POST | `/api/users/login` | ❌ | Login & get JWT token |
| GET | `/api/users/profile` | ✅ | Get user profile |
| PUT | `/api/users/profile` | ✅ | Update user profile |
| PUT | `/api/users/change-password` | ✅ | Change password |

### Courses

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| GET | `/api/courses` | ❌ | Get all courses |
| GET | `/api/courses/:id` | ❌ | Get course details |
| POST | `/api/courses` | ✅ | Create new course |
| PUT | `/api/courses/:id` | ✅ | Update course |
| DELETE | `/api/courses/:id` | ✅ | Delete course |
| POST | `/api/courses/:id/enroll` | ✅ | Enroll in course |
| POST | `/api/courses/:id/review` | ✅ | Add course review |

## 🎯 Key Pages & Sections

### 1. **Dashboard** (Home)
- Quick statistics with animated cards
- Featured courses display
- Student learning metrics
- Progress tracking

### 2. **Browse Courses**
- Filter by difficulty level (Beginner, Intermediate, Advanced)
- Sort options (Newest, Highest Rating, Price)
- Course cards with metadata
- Enrollment button

### 3. **My Courses**
- View all enrolled courses
- Track progress with progress bars
- Access course materials
- Participate in discussions

### 4. **Create Course** (Instructor)
- Comprehensive course form
- Category selection
- Pricing and duration
- Course description
- Difficulty level settings

### 5. **My Courses** (Instructor)
- Management table with:
  - Course performance metrics
  - Student count
  - Average rating
  - Revenue tracking
  - Edit/Delete actions

### 6. **Analytics Dashboard**
- Total students across courses
- Total revenue
- Average course rating
- Student completion rate
- Performance insights

### 7. **Profile Management**
- Edit name and email
- View account role
- Change password
- Security settings

### 8. **Certificates**
- Display all earned certificates
- Download options
- Course verification
- Achievement tracking

### 9. **Settings**
- Notification preferences
- Email alerts
- Learning summaries
- Account management

## 🎨 Design Features

### Color Scheme
- **Primary**: #667eea (Indigo)
- **Secondary**: #764ba2 (Purple)
- **Success**: #4CAF50 (Green)
- **Danger**: #f44336 (Red)
- **Warning**: #FF9800 (Orange)
- **Info**: #2196F3 (Blue)

### Typography
- Font: Segoe UI, sans-serif
- Responsive text sizing
- Professional hierarchy

### Components
- ✅ Stat cards with hover effects
- ✅ Course cards with image placeholders
- ✅ Data tables with sorting
- ✅ Alert notifications
- ✅ Badge components
- ✅ Progress bars
- ✅ Form controls
- ✅ Navigation menu

## 🔐 Security Features

- **JWT Authentication** - Secure token-based auth
- **Password Hashing** - bcryptjs for secure password storage
- **Authorization** - Protected API endpoints
- **Input Validation** - Form validation on client and server
- **CORS** - Cross-origin request handling

## 📊 Database Models

### User Model
```javascript
{
  name: String,
  email: String (unique),
  password: String (hashed),
  role: String (student/instructor),
  createdAt: Date,
  updatedAt: Date
}
```

### Course Model
```javascript
{
  title: String,
  description: String,
  instructor: ObjectId (ref: User),
  category: String,
  level: String (beginner/intermediate/advanced),
  duration: Number (hours),
  price: Number,
  image: String,
  students: [ObjectId],
  rating: Number,
  reviews: [{
    user: ObjectId,
    rating: Number,
    comment: String,
    createdAt: Date
  }],
  createdAt: Date,
  updatedAt: Date
}
```

## 🚀 Deployment

### Prerequisites for Production
- Node.js hosting (Heroku, AWS, DigitalOcean)
- MongoDB Atlas (Cloud)
- SSL certificate
- Environment variables configured

### Production Checklist
- [ ] Set secure JWT_SECRET
- [ ] Configure MONGO_URI for production
- [ ] Enable HTTPS
- [ ] Set proper CORS origins
- [ ] Configure rate limiting
- [ ] Set up error logging
- [ ] Enable database backups
- [ ] Configure email notifications

## 📦 Technology Stack

| Layer | Technology |
|-------|-----------|
| Frontend | HTML5, CSS3, JavaScript (Vanilla) |
| Backend | Node.js, Express.js |
| Database | MongoDB with Mongoose ODM |
| Authentication | JWT (JSON Web Tokens) |
| Security | bcryptjs, CORS |
| Styling | Custom CSS with gradients |
| Hosting | Node.js server |

## 🐛 Troubleshooting

### Server won't start
- Check port 5000 is free: `netstat -tlnp | grep 5000`
- Check MongoDB connection string
- Review error logs in terminal

### Login fails
- Verify user exists in database
- Check password is correct
- Ensure JWT_SECRET is set

### Courses not loading
- Check MongoDB connection
- Verify course collection exists
- Check browser console for errors

## 📚 API Examples

### Register User
```bash
curl -X POST http://localhost:5000/api/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Create Course
```bash
curl -X POST http://localhost:5000/api/courses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Advanced JavaScript",
    "description": "Master modern JavaScript",
    "category": "Programming",
    "level": "advanced",
    "duration": 40,
    "price": 49.99
  }'
```

## 🎓 Learning Outcomes

This project demonstrates:
- Full-stack MERN architecture
- RESTful API design
- JWT authentication
- Database modeling
- Responsive web design
- Form handling
- State management
- Error handling
- Professional UI/UX design

## 📄 License

MIT License - Feel free to use for personal or commercial projects.

## 🤝 Support

For issues or questions:
1. Check the troubleshooting section
2. Review API documentation
3. Check browser console for errors
4. Verify MongoDB connection

## 🎉 Features Coming Soon

- 💬 Discussion forums
- 📹 Video streaming
- 🎤 Live classes
- 📝 Quizzes & assessments
- 🔔 Real-time notifications
- 💳 Payment integration
- 📧 Email notifications
- 🌍 Multi-language support
- 📱 Mobile app

---

**Version**: 1.0.0  
**Last Updated**: April 2026  
**Status**: Production Ready ✅
