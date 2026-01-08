import 'student.dart';

class Enrollment {
  final String? id;
  final String studentId;
  final Student? student;
  final String subjectCode;
  final String subjectName;
  final int units;
  final String semester;
  final DateTime? createdAt;

  Enrollment({
    this.id,
    required this.studentId,
    this.student,
    required this.subjectCode,
    required this.subjectName,
    required this.units,
    required this.semester,
    this.createdAt,
  });

  factory Enrollment.fromJson(Map<String, dynamic> json) {
    return Enrollment(
      id: json['_id'],
      studentId: json['studentId'] is String
          ? json['studentId']
          : json['studentId']?['_id'] ?? '',
      student: json['studentId'] is Map
          ? Student.fromJson(json['studentId'])
          : null,
      subjectCode: json['subjectCode'] ?? '',
      subjectName: json['subjectName'] ?? '',
      units: json['units'] ?? 0,
      semester: json['semester'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'studentId': studentId,
      'subjectCode': subjectCode,
      'subjectName': subjectName,
      'units': units,
      'semester': semester,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Enrollment copyWith({
    String? id,
    String? studentId,
    Student? student,
    String? subjectCode,
    String? subjectName,
    int? units,
    String? semester,
    DateTime? createdAt,
  }) {
    return Enrollment(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      student: student ?? this.student,
      subjectCode: subjectCode ?? this.subjectCode,
      subjectName: subjectName ?? this.subjectName,
      units: units ?? this.units,
      semester: semester ?? this.semester,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}




