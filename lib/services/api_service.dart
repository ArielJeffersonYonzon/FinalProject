import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';
import '../models/enrollment.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api';

  // Student endpoints
  static Future<List<Student>> getStudents() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/students'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> studentsJson = data['data'];
        return studentsJson.map((json) => Student.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load students');
      }
    } catch (e) {
      throw Exception('Error fetching students: $e');
    }
  }

  static Future<Student> getStudentById(String id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/students/$id'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Student.fromJson(data['data']);
      } else {
        throw Exception('Failed to load student');
      }
    } catch (e) {
      throw Exception('Error fetching student: $e');
    }
  }

  static Future<Student> createStudent(Student student) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/students'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'studentId': student.studentId,
          'name': student.name,
          'email': student.email,
          'course': student.course,
          'yearLevel': student.yearLevel,
        }),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Student.fromJson(data['data']);
      } else {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to create student');
      }
    } catch (e) {
      throw Exception('Error creating student: $e');
    }
  }

  static Future<Student> updateStudent(String id, Student student) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/students/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': student.name,
          'email': student.email,
          'course': student.course,
          'yearLevel': student.yearLevel,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Student.fromJson(data['data']);
      } else {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to update student');
      }
    } catch (e) {
      throw Exception('Error updating student: $e');
    }
  }

  static Future<void> deleteStudent(String id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/students/$id'));

      if (response.statusCode != 200) {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to delete student');
      }
    } catch (e) {
      throw Exception('Error deleting student: $e');
    }
  }

  // Enrollment endpoints
  static Future<List<Enrollment>> getEnrollments() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/enrollments'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> enrollmentsJson = data['data'];
        return enrollmentsJson
            .map((json) => Enrollment.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load enrollments');
      }
    } catch (e) {
      throw Exception('Error fetching enrollments: $e');
    }
  }

  static Future<List<Enrollment>> getEnrollmentsByStudent(
      String studentId) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/enrollments/student/$studentId'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> enrollmentsJson = data['data'];
        return enrollmentsJson
            .map((json) => Enrollment.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load enrollments');
      }
    } catch (e) {
      throw Exception('Error fetching enrollments: $e');
    }
  }

  static Future<Enrollment> createEnrollment(Enrollment enrollment) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/enrollments'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'studentId': enrollment.studentId,
          'subjectCode': enrollment.subjectCode,
          'subjectName': enrollment.subjectName,
          'units': enrollment.units,
          'semester': enrollment.semester,
        }),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Enrollment.fromJson(data['data']);
      } else {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to create enrollment');
      }
    } catch (e) {
      throw Exception('Error creating enrollment: $e');
    }
  }

  static Future<Enrollment> updateEnrollment(
      String id, Enrollment enrollment) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/enrollments/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'subjectCode': enrollment.subjectCode,
          'subjectName': enrollment.subjectName,
          'units': enrollment.units,
          'semester': enrollment.semester,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Enrollment.fromJson(data['data']);
      } else {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to update enrollment');
      }
    } catch (e) {
      throw Exception('Error updating enrollment: $e');
    }
  }

  static Future<void> deleteEnrollment(String id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/enrollments/$id'));

      if (response.statusCode != 200) {
        final Map<String, dynamic> error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to delete enrollment');
      }
    } catch (e) {
      throw Exception('Error deleting enrollment: $e');
    }
  }
}

