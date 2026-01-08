class Student {
  final String? id;
  final String studentId;
  final String name;
  final String email;
  final String course;
  final int yearLevel;
  final DateTime? createdAt;

  Student({
    this.id,
    required this.studentId,
    required this.name,
    required this.email,
    required this.course,
    required this.yearLevel,
    this.createdAt,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['_id'],
      studentId: json['studentId'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      course: json['course'] ?? '',
      yearLevel: json['yearLevel'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'studentId': studentId,
      'name': name,
      'email': email,
      'course': course,
      'yearLevel': yearLevel,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Student copyWith({
    String? id,
    String? studentId,
    String? name,
    String? email,
    String? course,
    int? yearLevel,
    DateTime? createdAt,
  }) {
    return Student(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      email: email ?? this.email,
      course: course ?? this.course,
      yearLevel: yearLevel ?? this.yearLevel,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}




