const mongoose = require('mongoose');

const studentSchema = new mongoose.Schema({
  studentId: {
    type: String,
    required: [true, 'Student ID is required'],
    unique: true,
    trim: true
  },
  name: {
    type: String,
    required: [true, 'Name is required'],
    trim: true
  },
  email: {
    type: String,
    required: [true, 'Email is required'],
    trim: true,
    lowercase: true
  },
  course: {
    type: String,
    required: [true, 'Course is required'],
    trim: true
  },
  yearLevel: {
    type: Number,
    required: [true, 'Year level is required'],
    min: [1, 'Year level must be at least 1'],
    max: [5, 'Year level cannot exceed 5']
  },
  createdAt: {
    type: Date,
    default: Date.now
  }
});

module.exports = mongoose.model('Student', studentSchema);




