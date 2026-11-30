class StudentRecord {
  final String name;
  final String studentId;
  final String email;
  final String program;
  final String yearLevel;
  final String contact;
  final String address;

  const StudentRecord({
    required this.name,
    required this.studentId,
    required this.email,
    required this.program,
    required this.yearLevel,
    this.contact = '',
    this.address = '',
  });

  /// Exercise 6 export format
  String toFileText() {
    final lines = <String>[
      'STUDENT INFORMATION',
      '',
      'Name: $name',
      'ID: $studentId',
      'Program: $program',
      'Year: $yearLevel',
      'Email: $email',
    ];
    if (contact.isNotEmpty) lines.add('Contact: $contact');
    if (address.isNotEmpty) lines.add('Address: $address');
    return lines.join('\n');
  }
}

/// What is read back from SharedPreferences (Exercise 5)
class SavedStudent {
  final String name;
  final String studentId;
  final String program;

  const SavedStudent({
    required this.name,
    required this.studentId,
    required this.program,
  });
}
