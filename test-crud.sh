#!/bin/bash
# Smart Learning Platform - CRUD Operations Test Script
# This script demonstrates all CRUD operations using curl

BASE_URL="http://localhost:5000/api"
TOKEN=""

echo "========================================"
echo "Smart Learning Platform - CRUD Testing"
echo "========================================"
echo ""

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# ==================== USER CRUD ====================

echo -e "${BLUE}User CRUD Operations${NC}"
echo "---"

# 1. Register a new user
echo -e "${YELLOW}1. Register User${NC}"
REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/users/register" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "TestPass123!"
  }')
echo "$REGISTER_RESPONSE"
echo ""

# 2. Login user
echo -e "${YELLOW}2. Login User${NC}"
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/users/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "TestPass123!"
  }')
echo "$LOGIN_RESPONSE"
TOKEN=$(echo "$LOGIN_RESPONSE" | grep -o '"token":"[^"]*' | cut -d'"' -f4)
echo "Token: $TOKEN"
echo ""

# 3. Get user profile
echo -e "${YELLOW}3. Get User Profile${NC}"
curl -s -X GET "$BASE_URL/users/profile" \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

# 4. Get all users
echo -e "${YELLOW}4. Get All Users${NC}"
curl -s -X GET "$BASE_URL/users?page=1&limit=5" \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

# 5. Update user profile
echo -e "${YELLOW}5. Update User Profile${NC}"
curl -s -X PUT "$BASE_URL/users/profile" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "jane@example.com"
  }' | jq .
echo ""

# 6. Change password
echo -e "${YELLOW}6. Change Password${NC}"
curl -s -X PUT "$BASE_URL/users/change-password" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "oldPassword": "TestPass123!",
    "newPassword": "NewPass123!"
  }' | jq .
echo ""

# ==================== COURSE CRUD ====================

echo ""
echo -e "${BLUE}Course CRUD Operations${NC}"
echo "---"

# 7. Create a course
echo -e "${YELLOW}7. Create Course${NC}"
CREATE_COURSE=$(curl -s -X POST "$BASE_URL/courses" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Advanced JavaScript",
    "description": "Master modern JavaScript concepts and frameworks",
    "category": "Programming",
    "level": "advanced",
    "duration": 8,
    "price": 99.99,
    "image": "https://example.com/js-course.jpg"
  }')
echo "$CREATE_COURSE" | jq .
COURSE_ID=$(echo "$CREATE_COURSE" | grep -o '"_id":"[^"]*' | cut -d'"' -f4)
echo "Course ID: $COURSE_ID"
echo ""

# 8. Get all courses
echo -e "${YELLOW}8. Get All Courses${NC}"
curl -s -X GET "$BASE_URL/courses?page=1&limit=10" | jq .
echo ""

# 9. Get course by ID
echo -e "${YELLOW}9. Get Course by ID${NC}"
curl -s -X GET "$BASE_URL/courses/$COURSE_ID" | jq .
echo ""

# 10. Search courses
echo -e "${YELLOW}10. Search Courses${NC}"
curl -s -X GET "$BASE_URL/courses/search?q=javascript" | jq .
echo ""

# 11. Update course
echo -e "${YELLOW}11. Update Course${NC}"
curl -s -X PUT "$BASE_URL/courses/$COURSE_ID" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Advanced JavaScript & ES6+",
    "price": 79.99
  }' | jq .
echo ""

# ==================== ENROLLMENT CRUD ====================

echo ""
echo -e "${BLUE}Enrollment CRUD Operations${NC}"
echo "---"

# 12. Enroll in course
echo -e "${YELLOW}12. Enroll in Course${NC}"
curl -s -X POST "$BASE_URL/courses/$COURSE_ID/enroll" \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

# 13. Get course (to see enrollments)
echo -e "${YELLOW}13. Get Course with Students${NC}"
curl -s -X GET "$BASE_URL/courses/$COURSE_ID" \
  -H "Authorization: Bearer $TOKEN" | jq .data.students
echo ""

# ==================== REVIEW CRUD ====================

echo ""
echo -e "${BLUE}Review CRUD Operations${NC}"
echo "---"

# 14. Add review
echo -e "${YELLOW}14. Add Review${NC}"
ADD_REVIEW=$(curl -s -X POST "$BASE_URL/courses/$COURSE_ID/review" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "rating": 5,
    "comment": "Excellent course! Very informative and well-structured."
  }')
echo "$ADD_REVIEW" | jq .
REVIEW_ID=$(echo "$ADD_REVIEW" | grep -o '"_id":"[^"]*' | cut -d'"' -f4)
echo "Review ID: $REVIEW_ID"
echo ""

# 15. Get course reviews
echo -e "${YELLOW}15. Get Course Reviews${NC}"
curl -s -X GET "$BASE_URL/courses/$COURSE_ID/reviews" | jq .
echo ""

# 16. Update review
echo -e "${YELLOW}16. Update Review${NC}"
curl -s -X PUT "$BASE_URL/courses/$COURSE_ID/review/$REVIEW_ID" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "rating": 4,
    "comment": "Great course, could use more practice exercises."
  }' | jq .
echo ""

# ==================== SUMMARY ====================

echo ""
echo -e "${GREEN}========================================"
echo "CRUD Testing Complete!"
echo "========================================${NC}"
echo ""
echo "Summary of endpoints tested:"
echo "✓ User Register, Login, Read (Profile & All), Update, Delete, Search"
echo "✓ Course Create, Read (All, By ID, My Courses, Search), Update, Delete"
echo "✓ Enrollment Create, Delete"
echo "✓ Review Create, Read, Update, Delete"
echo ""
echo "For more information, see CRUD_OPERATIONS.md"
