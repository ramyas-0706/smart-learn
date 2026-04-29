const express = require("express");
const router = express.Router();
const Course = require("../models/course");
const auth = require("../middleware/auth");

// ==================== READ OPERATIONS ====================

// GET all courses with filtering & pagination
router.get("/", async (req, res) => {
  try {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 10;
    const skip = (page - 1) * limit;
    
    const filter = {};
    
    // Filter by category
    if (req.query.category) {
      filter.category = req.query.category;
    }
    
    // Filter by level
    if (req.query.level) {
      filter.level = req.query.level;
    }
    
    // Filter by price range
    if (req.query.minPrice || req.query.maxPrice) {
      filter.price = {};
      if (req.query.minPrice) filter.price.$gte = parseFloat(req.query.minPrice);
      if (req.query.maxPrice) filter.price.$lte = parseFloat(req.query.maxPrice);
    }
    
    // Search by title or description
    if (req.query.search) {
      filter.$or = [
        { title: { $regex: req.query.search, $options: "i" } },
        { description: { $regex: req.query.search, $options: "i" } }
      ];
    }
    
    const courses = await Course.find(filter)
      .populate("instructor", "name email")
      .populate("students", "name email")
      .skip(skip)
      .limit(limit)
      .sort({ createdAt: -1 });
    
    const total = await Course.countDocuments(filter);
    
    res.json({
      success: true,
      data: courses,
      pagination: {
        page,
        limit,
        total,
        pages: Math.ceil(total / limit)
      }
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// GET course by ID
router.get("/:id", async (req, res) => {
  try {
    const course = await Course.findById(req.params.id)
      .populate("instructor", "name email")
      .populate("students", "name email")
      .populate("reviews.user", "name email");
    
    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }
    
    res.json({
      success: true,
      data: course
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// GET courses by instructor (protected)
router.get("/instructor/my-courses", auth, async (req, res) => {
  try {
    const courses = await Course.find({ instructor: req.user.id })
      .populate("instructor", "name email")
      .populate("students", "name email");
    
    res.json({
      success: true,
      data: courses,
      count: courses.length
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// GET reviews for a course
router.get("/:id/reviews", async (req, res) => {
  try {
    const course = await Course.findById(req.params.id)
      .populate("reviews.user", "name email");
    
    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }
    
    res.json({
      success: true,
      data: course.reviews,
      rating: course.rating,
      count: course.reviews.length
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== CREATE OPERATIONS ====================

// CREATE course (protected - instructor only)
router.post("/", auth, async (req, res) => {
  try {
    const { title, description, category, level, duration, price, image } = req.body;

    if (!title || !description || !category) {
      return res.status(400).json({ 
        success: false,
        message: "Title, description, and category are required" 
      });
    }

    const course = new Course({
      title,
      description,
      category,
      level,
      duration,
      price,
      image,
      instructor: req.user.id
    });

    await course.save();
    
    res.status(201).json({ 
      success: true,
      message: "Course created successfully",
      data: course
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== UPDATE OPERATIONS ====================

// UPDATE course (protected - instructor only)
router.put("/:id", auth, async (req, res) => {
  try {
    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    if (course.instructor.toString() !== req.user.id) {
      return res.status(403).json({ 
        success: false,
        message: "You can only update your own courses" 
      });
    }

    const { title, description, category, level, duration, price, image } = req.body;

    if (title) course.title = title;
    if (description) course.description = description;
    if (category) course.category = category;
    if (level) course.level = level;
    if (duration) course.duration = duration;
    if (price !== undefined) course.price = price;
    if (image) course.image = image;

    await course.save();
    
    res.json({ 
      success: true,
      message: "Course updated successfully",
      data: course
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== DELETE OPERATIONS ====================

// DELETE course (protected - instructor only)
router.delete("/:id", auth, async (req, res) => {
  try {
    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    if (course.instructor.toString() !== req.user.id) {
      return res.status(403).json({ 
        success: false,
        message: "You can only delete your own courses" 
      });
    }

    await Course.findByIdAndDelete(req.params.id);
    
    res.json({ 
      success: true,
      message: "Course deleted successfully" 
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== ENROLLMENT OPERATIONS ====================

// ENROLL in course (protected)
router.post("/:id/enroll", auth, async (req, res) => {
  try {
    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    if (course.students.includes(req.user.id)) {
      return res.status(400).json({ 
        success: false,
        message: "Already enrolled in this course" 
      });
    }

    course.students.push(req.user.id);
    await course.save();
    
    res.json({ 
      success: true,
      message: "Enrolled successfully",
      data: course
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// UNENROLL from course (protected)
router.post("/:id/unenroll", auth, async (req, res) => {
  try {
    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    if (!course.students.includes(req.user.id)) {
      return res.status(400).json({ 
        success: false,
        message: "Not enrolled in this course" 
      });
    }

    course.students = course.students.filter(
      id => id.toString() !== req.user.id
    );
    
    await course.save();
    
    res.json({ 
      success: true,
      message: "Unenrolled successfully",
      data: course
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== REVIEW OPERATIONS ====================

// ADD review (protected)
router.post("/:id/review", auth, async (req, res) => {
  try {
    const { rating, comment } = req.body;

    if (!rating || rating < 1 || rating > 5) {
      return res.status(400).json({ 
        success: false,
        message: "Rating must be between 1 and 5" 
      });
    }

    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    // Check if user already reviewed this course
    const existingReview = course.reviews.find(
      r => r.user.toString() === req.user.id
    );
    
    if (existingReview) {
      return res.status(400).json({ 
        success: false,
        message: "You have already reviewed this course" 
      });
    }

    const review = {
      user: req.user.id,
      rating,
      comment
    };

    course.reviews.push(review);

    // Update course rating
    const avgRating = course.reviews.reduce((sum, r) => sum + r.rating, 0) / course.reviews.length;
    course.rating = Math.round(avgRating * 10) / 10; // Round to 1 decimal

    await course.save();
    
    res.status(201).json({ 
      success: true,
      message: "Review added successfully",
      data: review,
      newRating: course.rating
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// UPDATE review (protected)
router.put("/:id/review/:reviewId", auth, async (req, res) => {
  try {
    const { rating, comment } = req.body;

    if (rating && (rating < 1 || rating > 5)) {
      return res.status(400).json({ 
        success: false,
        message: "Rating must be between 1 and 5" 
      });
    }

    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    const review = course.reviews.find(
      r => r._id.toString() === req.params.reviewId
    );

    if (!review) {
      return res.status(404).json({ 
        success: false,
        message: "Review not found" 
      });
    }

    if (review.user.toString() !== req.user.id) {
      return res.status(403).json({ 
        success: false,
        message: "You can only update your own reviews" 
      });
    }

    if (rating) review.rating = rating;
    if (comment) review.comment = comment;

    // Update course rating
    const avgRating = course.reviews.reduce((sum, r) => sum + r.rating, 0) / course.reviews.length;
    course.rating = Math.round(avgRating * 10) / 10;

    await course.save();
    
    res.json({ 
      success: true,
      message: "Review updated successfully",
      data: review,
      newRating: course.rating
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// DELETE review (protected)
router.delete("/:id/review/:reviewId", auth, async (req, res) => {
  try {
    const course = await Course.findById(req.params.id);

    if (!course) {
      return res.status(404).json({ 
        success: false,
        message: "Course not found" 
      });
    }

    const review = course.reviews.find(
      r => r._id.toString() === req.params.reviewId
    );

    if (!review) {
      return res.status(404).json({ 
        success: false,
        message: "Review not found" 
      });
    }

    if (review.user.toString() !== req.user.id) {
      return res.status(403).json({ 
        success: false,
        message: "You can only delete your own reviews" 
      });
    }

    course.reviews = course.reviews.filter(
      r => r._id.toString() !== req.params.reviewId
    );

    // Update course rating
    if (course.reviews.length > 0) {
      const avgRating = course.reviews.reduce((sum, r) => sum + r.rating, 0) / course.reviews.length;
      course.rating = Math.round(avgRating * 10) / 10;
    } else {
      course.rating = 0;
    }

    await course.save();
    
    res.json({ 
      success: true,
      message: "Review deleted successfully",
      newRating: course.rating
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

// ==================== SEARCH OPERATIONS ====================

// SEARCH courses
router.get("/search", async (req, res) => {
  try {
    const { q } = req.query;
    
    if (!q) {
      return res.status(400).json({ 
        success: false,
        message: "Search query is required" 
      });
    }
    
    const courses = await Course.find({
      $or: [
        { title: { $regex: q, $options: "i" } },
        { description: { $regex: q, $options: "i" } },
        { category: { $regex: q, $options: "i" } }
      ]
    }).populate("instructor", "name email");
    
    res.json({
      success: true,
      data: courses,
      count: courses.length
    });
  } catch (err) {
    res.status(500).json({ 
      success: false,
      message: err.message 
    });
  }
});

module.exports = router;
