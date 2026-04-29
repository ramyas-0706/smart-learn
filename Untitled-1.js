const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");
const helmet = require("helmet");
require("dotenv").config();

// Import Routes
const userRoutes = require("./routes/userRoutes");
const courseRoutes = require("./routes/courseRoutes");

const app = express();

// ==================== MIDDLEWARE ====================

// Security
app.use(helmet());

// CORS Configuration
app.use(cors({
  origin: process.env.CORS_ORIGIN || "*",
  credentials: true,
  methods: ["GET", "POST", "PUT", "DELETE", "PATCH"],
  allowedHeaders: ["Content-Type", "Authorization"]
}));

// Body Parser
app.use(express.json({ limit: "50mb" }));
app.use(express.urlencoded({ limit: "50mb", extended: true }));

// Static Files
app.use(express.static("public"));

// Request Logging Middleware
app.use((req, res, next) => {
  const timestamp = new Date().toISOString();
  console.log(`[${timestamp}] ${req.method} ${req.path}`);
  next();
});

// ==================== API ROUTES ====================

// Health Check
app.get("/api/health", (req, res) => {
  res.json({ 
    status: "healthy",
    server: "Smart Learning API",
    timestamp: new Date().toISOString(),
    uptime: process.uptime()
  });
});

// API Version
app.get("/api/version", (req, res) => {
  res.json({ 
    version: "1.0.0",
    name: "Smart Learning Platform"
  });
});

// User Routes
app.use("/api/users", userRoutes);

// Course Routes
app.use("/api/courses", courseRoutes);

// ==================== ERROR HANDLING ====================

// 404 Handler
app.use((req, res) => {
  res.status(404).json({
    success: false,
    message: "Route not found",
    path: req.path
  });
});

// Global Error Handler
app.use((err, req, res, next) => {
  console.error(`[ERROR] ${err.message}`);
  
  const statusCode = err.statusCode || 500;
  const message = err.message || "Internal Server Error";
  
  res.status(statusCode).json({
    success: false,
    message,
    ...(process.env.NODE_ENV === "development" && { stack: err.stack })
  });
});

// ==================== DATABASE CONNECTION ====================

mongoose.connect(process.env.MONGO_URI)
  .then(() => {
    console.log("✅ MongoDB Connected Successfully");
  })
  .catch(err => {
    console.error("❌ MongoDB Connection Error:", err.message);
  });

// ==================== SERVER STARTUP ====================

const PORT = process.env.PORT || 5000;
const server = app.listen(PORT, () => {
  console.log("🚀 Server running on port " + PORT);
  console.log(`📌 API Base URL: http://localhost:${PORT}/api`);
  console.log(`🌐 Environment: ${process.env.NODE_ENV || "development"}`);
});

// Graceful Shutdown
process.on("SIGTERM", () => {
  console.log("SIGTERM signal received: closing HTTP server");
  server.close(() => {
    console.log("HTTP server closed");
    mongoose.connection.close();
  });
});