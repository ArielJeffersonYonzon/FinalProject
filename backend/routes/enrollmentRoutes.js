const express = require('express');
const router = express.Router();
const {
  createEnrollment,
  getAllEnrollments,
  getEnrollmentsByStudent,
  updateEnrollment,
  deleteEnrollment
} = require('../controllers/enrollmentController');

router.post('/', createEnrollment);
router.get('/', getAllEnrollments);
router.get('/student/:studentId', getEnrollmentsByStudent);
router.put('/:id', updateEnrollment);
router.delete('/:id', deleteEnrollment);

module.exports = router;




