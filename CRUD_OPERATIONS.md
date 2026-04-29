# Complete CRUD Operations Guide - Smart Learning Platform

## Overview
This guide covers all Create, Read, Update, and Delete (CRUD) operations available in the Smart Learning Platform API.

---

## 🔐 USER MANAGEMENT CRUD

### CREATE - Register New User
```
POST /api/users/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "SecurePass123!"
}

Response (201):
{
  "success": true,
  "message": "User registered successfully"
}
```

### READ - Get All Users (Admin/Paginated)
```
GET /api/users?page=1&limit=10
Authorization: Bearer TOKEN
Headers: {...auth headers}

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "userId123",
      "name": "John Doe",
      "email": "john@example.com",
      "role": "student",
      "createdAt": "2024-04-13T10:00:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 10,
    "total": 50,
    "pages": 5
  }
}
```

### READ - Get Current User Profile
```
GET /api/users/profile
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "data": {
    "_id": "userId123",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "student",
    "createdAt": "2024-04-13T10:00:00Z"
  }
}
```

### READ - Get User by ID
```
GET /api/users/:userId
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "data": {
    "_id": "userId123",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "student"
  }
}
```

### READ - Search Users
```
GET /api/users/search?q=john
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "userId123",
      "name": "John Doe",
      "email": "john@example.com",
      "role": "student"
    }
  ],
  "count": 1
}
```

### UPDATE - Update User Profile
```
PUT /api/users/profile
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "name": "Jane Doe",
  "email": "jane@example.com"
}

Response (200):
{
  "success": true,
  "message": "Profile updated successfully",
  "data": {
    "_id": "userId123",
    "name": "Jane Doe",
    "email": "jane@example.com",
    "role": "student"
  }
}
```

### UPDATE - Update User by ID (Admin)
```
PUT /api/users/:userId
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "name": "Updated Name",
  "email": "newemail@example.com",
  "role": "instructor"
}

Response (200):
{
  "success": true,
  "message": "User updated successfully",
  "data": {
    "_id": "userId123",
    "name": "Updated Name",
    "email": "newemail@example.com",
    "role": "instructor"
  }
}
```

### UPDATE - Change Password
```
PUT /api/users/change-password
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "oldPassword": "OldPass123!",
  "newPassword": "NewPass123!"
}

Response (200):
{
  "success": true,
  "message": "Password changed successfully"
}
```

### DELETE - Delete User Account
```
DELETE /api/users/:userId
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "message": "User account deleted successfully"
}
```

---

## 📚 COURSE MANAGEMENT CRUD

### CREATE - Create New Course
```
POST /api/courses
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "title": "Advanced JavaScript",
  "description": "Master modern JavaScript concepts and frameworks",
  "category": "Programming",
  "level": "advanced",
  "duration": 8,
  "price": 99.99,
  "image": "https://example.com/image.jpg"
}

Response (201):
{
  "success": true,
  "message": "Course created successfully",
  "data": {
    "_id": "courseId123",
    "title": "Advanced JavaScript",
    "description": "Master modern JavaScript concepts and frameworks",
    "category": "Programming",
    "level": "advanced",
    "duration": 8,
    "price": 99.99,
    "instructor": "userId456",
    "students": [],
    "rating": 0,
    "reviews": [],
    "createdAt": "2024-04-13T10:00:00Z"
  }
}
```

### READ - Get All Courses (with Filters)
```
GET /api/courses?page=1&limit=10&category=Programming&level=advanced&search=javascript
Content-Type: application/json

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "courseId123",
      "title": "Advanced JavaScript",
      "description": "Master modern JavaScript concepts",
      "category": "Programming",
      "level": "advanced",
      "duration": 8,
      "price": 99.99,
      "rating": 4.5,
      "instructor": {
        "_id": "userId456",
        "name": "Jane Instructor",
        "email": "jane@example.com"
      },
      "students": ["userId1", "userId2", ...]
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 10,
    "total": 25,
    "pages": 3
  }
}
```

### READ - Get Course by ID
```
GET /api/courses/:courseId
Content-Type: application/json

Response (200):
{
  "success": true,
  "data": {
    "_id": "courseId123",
    "title": "Advanced JavaScript",
    "description": "Master modern JavaScript concepts",
    "category": "Programming",
    "level": "advanced",
    "duration": 8,
    "price": 99.99,
    "rating": 4.5,
    "instructor": {
      "_id": "userId456",
      "name": "Jane Instructor",
      "email": "jane@example.com"
    },
    "students": [...],
    "reviews": [
      {
        "_id": "reviewId1",
        "user": {
          "_id": "userId1",
          "name": "John Review"
        },
        "rating": 5,
        "comment": "Great course!",
        "createdAt": "2024-04-10T10:00:00Z"
      }
    ]
  }
}
```

### READ - Get My Courses (Instructor)
```
GET /api/courses/instructor/my-courses
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "courseId123",
      "title": "Advanced JavaScript",
      "description": "Master modern JavaScript concepts",
      "category": "Programming",
      "students": ["userId1", "userId2", ...]
      // ... other course fields
    }
  ],
  "count": 3
}
```

### READ - Get Course Reviews
```
GET /api/courses/:courseId/reviews

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "reviewId1",
      "user": {
        "_id": "userId1",
        "name": "John Reviewer",
        "email": "john@example.com"
      },
      "rating": 5,
      "comment": "Excellent course!",
      "createdAt": "2024-04-10T10:00:00Z"
    }
  ],
  "rating": 4.7,
  "count": 15
}
```

### READ - Search Courses
```
GET /api/courses/search?q=javascript

Response (200):
{
  "success": true,
  "data": [
    {
      "_id": "courseId123",
      "title": "Advanced JavaScript",
      "description": "Master modern JavaScript concepts",
      "category": "Programming",
      "instructor": {
        "_id": "userId456",
        "name": "Jane Instructor"
      }
    }
  ],
  "count": 5
}
```

### UPDATE - Update Course
```
PUT /api/courses/:courseId
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "title": "Updated Course Title",
  "description": "Updated description",
  "level": "intermediate",
  "price": 79.99
}

Response (200):
{
  "success": true,
  "message": "Course updated successfully",
  "data": {
    "_id": "courseId123",
    "title": "Updated Course Title",
    "description": "Updated description",
    "level": "intermediate",
    "price": 79.99,
    // ... other course fields
  }
}
```

### DELETE - Delete Course
```
DELETE /api/courses/:courseId
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "message": "Course deleted successfully"
}
```

---

## 👥 ENROLLMENT CRUD

### CREATE - Enroll in Course
```
POST /api/courses/:courseId/enroll
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "message": "Enrolled successfully",
  "data": {
    "_id": "courseId123",
    "title": "Advanced JavaScript",
    "students": ["userId1", "userId2", "userId3"],
    // ... other course fields
  }
}
```

### DELETE - Unenroll from Course
```
POST /api/courses/:courseId/unenroll
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "message": "Unenrolled successfully",
  "data": {
    "_id": "courseId123",
    "title": "Advanced JavaScript",
    "students": ["userId1", "userId2"],
    // ... other course fields
  }
}
```

---

## ⭐ REVIEW CRUD

### CREATE - Add Review
```
POST /api/courses/:courseId/review
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "rating": 5,
  "comment": "Excellent course! Very informative."
}

Response (201):
{
  "success": true,
  "message": "Review added successfully",
  "data": {
    "_id": "reviewId123",
    "user": "userId001",
    "rating": 5,
    "comment": "Excellent course! Very informative.",
    "createdAt": "2024-04-13T10:30:00Z"
  },
  "newRating": 4.7
}
```

### UPDATE - Update Review
```
PUT /api/courses/:courseId/review/:reviewId
Authorization: Bearer TOKEN
Content-Type: application/json

{
  "rating": 4,
  "comment": "Good course, could use more examples."
}

Response (200):
{
  "success": true,
  "message": "Review updated successfully",
  "data": {
    "_id": "reviewId123",
    "user": "userId001",
    "rating": 4,
    "comment": "Good course, could use more examples.",
    "createdAt": "2024-04-13T10:30:00Z"
  },
  "newRating": 4.5
}
```

### DELETE - Delete Review
```
DELETE /api/courses/:courseId/review/:reviewId
Authorization: Bearer TOKEN

Response (200):
{
  "success": true,
  "message": "Review deleted successfully",
  "newRating": 4.6
}
```

---

## 🔑 Authentication

### LOGIN
```
POST /api/users/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "SecurePass123!"
}

Response (200):
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "userId123",
    "name": "John Doe",
    "role": "student"
  }
}
```

Use the token in headers for protected routes:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

## 🔍 Query Parameters

### Pagination
```
?page=1&limit=10
```

### Filtering (Courses)
```
?category=Programming
?level=advanced
?minPrice=0&maxPrice=100
```

### Search
```
?search=javascript
```

### Combined Example
```
GET /api/courses?page=1&limit=10&category=Programming&level=advanced&search=javascript&minPrice=50&maxPrice=150
```

---

## 📊 Response Structure

### Success Response
```json
{
  "success": true,
  "message": "Operation successful",
  "data": {...},
  "pagination": {} // only if applicable
}
```

### Error Response
```json
{
  "success": false,
  "message": "Error description"
}
```

---

## ⚠️ Common Error Codes

| Code | Message | Reason |
|------|---------|--------|
| 400 | Bad Request | Invalid input data |
| 401 | Unauthorized | Missing or invalid token |
| 403 | Forbidden | Don't have permission |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Duplicate entry or constraint violation |
| 500 | Server Error | Internal server error |

---

## 💡 Usage Examples with cURL

### Register User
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

### Create Course (with token)
```bash
TOKEN="your_jwt_token_here"
curl -X POST http://localhost:5000/api/courses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Advanced JavaScript",
    "description": "Master JS fundamentals",
    "category": "Programming",
    "level": "advanced",
    "duration": 8,
    "price": 99.99
  }'
```

### Enroll in Course
```bash
TOKEN="your_jwt_token_here"
COURSE_ID="course_id_here"
curl -X POST http://localhost:5000/api/courses/$COURSE_ID/enroll \
  -H "Authorization: Bearer $TOKEN"
```

### Get All Courses with Filters
```bash
curl "http://localhost:5000/api/courses?page=1&limit=10&category=Programming&level=advanced"
```

---

## 📝 Notes

- All protected routes require JWT token in `Authorization` header
- Tokens expire after 1 day by default
- Only course instructor can update/delete their own courses
- Only review author can update/delete their reviews
- Enrollment is per-user (no duplicates)
- Course ratings are automatically calculated from reviews
- Passwords are hashed with bcryptjs for security

---

**Last Updated**: April 13, 2026  
**API Version**: 1.0.0  
**Status**: ✅ Production Ready
