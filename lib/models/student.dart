const List<String> courses = ['BSIT', 'BSCS', 'BSIS'];
const List<String> yearLevels = [
  '1st Year',
  '2nd Year',
  '3rd Year',
  '4th Year',
];

class Student {
  String id;
  String name;
  String course;
  double grade;
  String email;
  String yearLevel;
  String contactNumber;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.grade,
    required this.email,
    required this.yearLevel,
    required this.contactNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'course': course,
      'grade': grade,
      'email': email,
      'yearLevel': yearLevel,
      'contactNumber': contactNumber,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      course: (json['course'] ?? 'BSIT').toString(),
      grade: (json['grade'] as num?)?.toDouble() ?? 0,
      email: (json['email'] ?? '').toString(),
      yearLevel: (json['yearLevel'] ?? '1st Year').toString(),
      contactNumber: (json['contactNumber'] ?? '').toString(),
    );
  }
}
