const Enrollment = require('../models/Enrollment');
const Student = require('../models/Student');

// @desc    Create a new enrollment
// @route   POST /api/enrollments
// @access  Public
const createEnrollment = async (req, res) => {
  try {
    const { studentId, subjectCode, subjectName, units, semester } = req.body;

    // Validation
    if (!studentId || !subjectCode || !subjectName || !units || !semester) {
      return res.status(400).json({
        success: false,
        message: 'Please provide all required fields: studentId, subjectCode, subjectName, units, semester'
      });
    }

    // Check if student exists
    const student = await Student.findById(studentId);
    if (!student) {
      return res.status(404).json({
        success: false,
        message: 'Student not found'
      });
    }

    const enrollment = await Enrollment.create({
      studentId,
      subjectCode,
      subjectName,
      units,
      semester
    });

    // Populate student details
    await enrollment.populate('studentId', 'studentId name email course yearLevel');

    res.status(201).json({
      success: true,
      data: enrollment
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};

// @desc    Get all enrollments
// @route   GET /api/enrollments
// @access  Public
const getAllEnrollments = async (req, res) => {
  try {
    const enrollments = await Enrollment.find()
      .populate('studentId', 'studentId name email course yearLevel')
      .sort({ createdAt: -1 });

    res.status(200).json({
      success: true,
      count: enrollments.length,
      data: enrollments
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};

// @desc    Get enrollments by student ID
// @route   GET /api/enrollments/student/:studentId
// @access  Public
const getEnrollmentsByStudent = async (req, res) => {
  try {
    const { studentId } = req.params;

    // Check if student exists
    const student = await Student.findById(studentId);
    if (!student) {
      return res.status(404).json({
        success: false,
        message: 'Student not found'
      });
    }

    const enrollments = await Enrollment.find({ studentId })
      .populate('studentId', 'studentId name email course yearLevel')
      .sort({ createdAt: -1 });

    res.status(200).json({
      success: true,
      count: enrollments.length,
      data: enrollments
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};

// @desc    Update enrollment
// @route   PUT /api/enrollments/:id
// @access  Public
const updateEnrollment = async (req, res) => {
  try {
    const { subjectCode, subjectName, units, semester } = req.body;

    const enrollment = await Enrollment.findById(req.params.id);

    if (!enrollment) {
      return res.status(404).json({
        success: false,
        message: 'Enrollment not found'
      });
    }

    // Update fields
    if (subjectCode) enrollment.subjectCode = subjectCode;
    if (subjectName) enrollment.subjectName = subjectName;
    if (units) enrollment.units = units;
    if (semester) enrollment.semester = semester;

    const updatedEnrollment = await enrollment.save();

    // Populate student details
    await updatedEnrollment.populate('studentId', 'studentId name email course yearLevel');

    res.status(200).json({
      success: true,
      data: updatedEnrollment
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};

// @desc    Delete enrollment
// @route   DELETE /api/enrollments/:id
// @access  Public
const deleteEnrollment = async (req, res) => {
  try {
    const enrollment = await Enrollment.findById(req.params.id);

    if (!enrollment) {
      return res.status(404).json({
        success: false,
        message: 'Enrollment not found'
      });
    }

    await enrollment.deleteOne();

    res.status(200).json({
      success: true,
      message: 'Enrollment deleted successfully',
      data: {}
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};

module.exports = {
  createEnrollment,
  getAllEnrollments,
  getEnrollmentsByStudent,
  updateEnrollment,
  deleteEnrollment
};




