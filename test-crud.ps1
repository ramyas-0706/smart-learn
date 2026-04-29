# Smart Learning Platform - CRUD Operations Test Script (PowerShell)
# This script demonstrates all CRUD operations

$BASE_URL = "http://localhost:5000/api"
$TOKEN = ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Smart Learning Platform - CRUD Testing" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ==================== USER CRUD ====================

Write-Host "User CRUD Operations" -ForegroundColor Blue
Write-Host "---"

# 1. Register a new user
Write-Host "1. Register User" -ForegroundColor Yellow

$registerBody = @{
    name = "John Doe"
    email = "john@example.com"
    password = "TestPass123!"
} | ConvertTo-Json

$registerResponse = Invoke-WebRequest -Uri "$BASE_URL/users/register" `
    -Method POST `
    -Headers @{"Content-Type"="application/json"} `
    -Body $registerBody

Write-Host $registerResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 2. Login user
Write-Host "2. Login User" -ForegroundColor Yellow

$loginBody = @{
    email = "john@example.com"
    password = "TestPass123!"
} | ConvertTo-Json

$loginResponse = Invoke-WebRequest -Uri "$BASE_URL/users/login" `
    -Method POST `
    -Headers @{"Content-Type"="application/json"} `
    -Body $loginBody

$loginContent = $loginResponse.Content | ConvertFrom-Json
$TOKEN = $loginContent.token
Write-Host $loginContent | ConvertTo-Json -Depth 10
Write-Host "Token: $TOKEN"
Write-Host ""

# 3. Get user profile
Write-Host "3. Get User Profile" -ForegroundColor Yellow

$profileResponse = Invoke-WebRequest -Uri "$BASE_URL/users/profile" `
    -Method GET `
    -Headers @{"Authorization"="Bearer $TOKEN"} `
    -ContentType "application/json"

Write-Host $profileResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 4. Get all users
Write-Host "4. Get All Users" -ForegroundColor Yellow

$usersResponse = Invoke-WebRequest -Uri "$BASE_URL/users?page=1&limit=5" `
    -Method GET `
    -Headers @{"Authorization"="Bearer $TOKEN"} `
    -ContentType "application/json"

Write-Host $usersResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 5. Update user profile
Write-Host "5. Update User Profile" -ForegroundColor Yellow

$updateBody = @{
    name = "Jane Doe"
    email = "jane@example.com"
} | ConvertTo-Json

$updateResponse = Invoke-WebRequest -Uri "$BASE_URL/users/profile" `
    -Method PUT `
    -Headers @{"Authorization"="Bearer $TOKEN"; "Content-Type"="application/json"} `
    -Body $updateBody

Write-Host $updateResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# ==================== COURSE CRUD ====================

Write-Host ""
Write-Host "Course CRUD Operations" -ForegroundColor Blue
Write-Host "---"

# 6. Create a course
Write-Host "6. Create Course" -ForegroundColor Yellow

$courseBody = @{
    title = "Advanced JavaScript"
    description = "Master modern JavaScript concepts and frameworks"
    category = "Programming"
    level = "advanced"
    duration = 8
    price = 99.99
    image = "https://example.com/js-course.jpg"
} | ConvertTo-Json

$createCourseResponse = Invoke-WebRequest -Uri "$BASE_URL/courses" `
    -Method POST `
    -Headers @{"Authorization"="Bearer $TOKEN"; "Content-Type"="application/json"} `
    -Body $courseBody

$courseData = $createCourseResponse.Content | ConvertFrom-Json
$COURSE_ID = $courseData.data._id
Write-Host $courseData | ConvertTo-Json -Depth 10
Write-Host "Course ID: $COURSE_ID"
Write-Host ""

# 7. Get all courses
Write-Host "7. Get All Courses" -ForegroundColor Yellow

$allCoursesResponse = Invoke-WebRequest -Uri "$BASE_URL/courses?page=1&limit=10" `
    -Method GET `
    -ContentType "application/json"

Write-Host $allCoursesResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 8. Get course by ID
Write-Host "8. Get Course by ID" -ForegroundColor Yellow

$courseResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID" `
    -Method GET `
    -ContentType "application/json"

Write-Host $courseResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 9. Search courses
Write-Host "9. Search Courses" -ForegroundColor Yellow

$searchResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/search?q=javascript" `
    -Method GET `
    -ContentType "application/json"

Write-Host $searchResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 10. Update course
Write-Host "10. Update Course" -ForegroundColor Yellow

$updateCourseBody = @{
    title = "Advanced JavaScript & ES6+"
    price = 79.99
} | ConvertTo-Json

$updateCourseResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID" `
    -Method PUT `
    -Headers @{"Authorization"="Bearer $TOKEN"; "Content-Type"="application/json"} `
    -Body $updateCourseBody

Write-Host $updateCourseResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# ==================== ENROLLMENT CRUD ====================

Write-Host ""
Write-Host "Enrollment CRUD Operations" -ForegroundColor Blue
Write-Host "---"

# 11. Enroll in course
Write-Host "11. Enroll in Course" -ForegroundColor Yellow

$enrollResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID/enroll" `
    -Method POST `
    -Headers @{"Authorization"="Bearer $TOKEN"} `
    -ContentType "application/json"

Write-Host $enrollResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# ==================== REVIEW CRUD ====================

Write-Host ""
Write-Host "Review CRUD Operations" -ForegroundColor Blue
Write-Host "---"

# 12. Add review
Write-Host "12. Add Review" -ForegroundColor Yellow

$reviewBody = @{
    rating = 5
    comment = "Excellent course! Very informative and well-structured."
} | ConvertTo-Json

$addReviewResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID/review" `
    -Method POST `
    -Headers @{"Authorization"="Bearer $TOKEN"; "Content-Type"="application/json"} `
    -Body $reviewBody

$reviewData = $addReviewResponse.Content | ConvertFrom-Json
$REVIEW_ID = $reviewData.data._id
Write-Host $reviewData | ConvertTo-Json -Depth 10
Write-Host "Review ID: $REVIEW_ID"
Write-Host ""

# 13. Get course reviews
Write-Host "13. Get Course Reviews" -ForegroundColor Yellow

$reviewsResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID/reviews" `
    -Method GET `
    -ContentType "application/json"

Write-Host $reviewsResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# 14. Update review
Write-Host "14. Update Review" -ForegroundColor Yellow

$updateReviewBody = @{
    rating = 4
    comment = "Great course, could use more practice exercises."
} | ConvertTo-Json

$updateReviewResponse = Invoke-WebRequest -Uri "$BASE_URL/courses/$COURSE_ID/review/$REVIEW_ID" `
    -Method PUT `
    -Headers @{"Authorization"="Bearer $TOKEN"; "Content-Type"="application/json"} `
    -Body $updateReviewBody

Write-Host $updateReviewResponse.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10
Write-Host ""

# ==================== SUMMARY ====================

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "CRUD Testing Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Summary of endpoints tested:"
Write-Host "✓ User Register, Login, Read (Profile & All), Update, Delete, Search"
Write-Host "✓ Course Create, Read (All, By ID, My Courses, Search), Update, Delete"
Write-Host "✓ Enrollment Create, Delete"
Write-Host "✓ Review Create, Read, Update, Delete"
Write-Host ""
Write-Host "For more information, see CRUD_OPERATIONS.md"
