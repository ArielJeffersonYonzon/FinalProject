import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/student.dart';
import '../services/api_service.dart';

class AddStudentScreen extends StatefulWidget {
  final Student? student;

  const AddStudentScreen({super.key, this.student});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentIdController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  bool _isLoading = false;
  bool _isEditMode = false;
  String? _selectedCourse;
  String? _selectedYearLevel;

  // Available courses
  final List<String> _courses = [
    'Arts & Sciences (English, Biology, Social Work)',
    'Business (Admin, Public Admin)',
    'Computing (CS, IT)',
    'Education (Elementary, Secondary, Tech-Voc)',
    'Hospitality (BS HM)',
    'Industrial Tech (Auto, Civil, Electronics)',
    'Engineering (BSCE, BSEE, BSME)',
    'Nursing (BSN)',
  ];

  // Available year levels
  final List<String> _yearLevels = ['1st', '2nd', '3rd', '4th'];

  @override
  void initState() {
    super.initState();
    _isEditMode = widget.student != null;
    if (_isEditMode) {
      _studentIdController.text = widget.student!.studentId;
      _nameController.text = widget.student!.name;
      _emailController.text = widget.student!.email;
      // Only set the course if it exists in the courses list
      final studentCourse = widget.student!.course.trim();
      if (studentCourse.isNotEmpty && _courses.contains(studentCourse)) {
        _selectedCourse = studentCourse;
      } else {
        // If the stored course is not in the list or empty, set to null
        _selectedCourse = null;
      }
      // Convert year level number to ordinal string (1 -> "1st", 2 -> "2nd", etc.)
      final yearLevelNum = widget.student!.yearLevel;
      if (yearLevelNum >= 1 && yearLevelNum <= 4) {
        _selectedYearLevel = _yearLevels[yearLevelNum - 1];
      } else {
        _selectedYearLevel = null;
      }
    }
    // Initialize to null if not in edit mode
    _selectedCourse ??= null;
    _selectedYearLevel ??= null;
  }

  @override
  void dispose() {
    _studentIdController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveStudent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Convert year level string to number ("1st" -> 1, "2nd" -> 2, etc.)
      final yearLevelNum = _selectedYearLevel != null 
          ? _yearLevels.indexOf(_selectedYearLevel!) + 1
          : 0;

      final student = Student(
        id: widget.student?.id,
        studentId: _studentIdController.text.trim(),
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        course: _selectedCourse ?? '',
        yearLevel: yearLevelNum,
      );

      if (_isEditMode) {
        await ApiService.updateStudent(widget.student!.id!, student);
      } else {
        await ApiService.createStudent(student);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                _isEditMode ? 'Student updated successfully' : 'Student created successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Student' : 'Add Student'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _studentIdController,
                decoration: const InputDecoration(
                  labelText: 'Student ID',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge),
                ),
                enabled: !_isEditMode,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter student ID';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: (_selectedCourse != null && _selectedCourse!.isNotEmpty && _courses.contains(_selectedCourse!)) 
                    ? _selectedCourse 
                    : null,
                decoration: const InputDecoration(
                  labelText: 'Course',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                  hintText: 'Select a course',
                ),
                items: _courses.map((String course) {
                  return DropdownMenuItem<String>(
                    value: course,
                    child: Text(course),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCourse = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a course';
                  }
                  return null;
                },
                isExpanded: true,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: (_selectedYearLevel != null && _selectedYearLevel!.isNotEmpty && _yearLevels.contains(_selectedYearLevel!)) 
                    ? _selectedYearLevel 
                    : null,
                decoration: const InputDecoration(
                  labelText: 'Year Level',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.numbers),
                  hintText: 'Select year level',
                ),
                items: _yearLevels.map((String yearLevel) {
                  return DropdownMenuItem<String>(
                    value: yearLevel,
                    child: Text(yearLevel),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedYearLevel = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select year level';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveStudent,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(_isEditMode ? 'Update Student' : 'Create Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




