class Faculty {
  final String name;
  final String email;
  final String department;
  final String contact;

  const Faculty({
    required this.name,
    required this.email,
    required this.department,
    required this.contact,
  });

  // Static mock data (Challenge 1)
  static const mock = [
    Faculty(
      name: 'Dr. Maria Santos',
      email: 'maria.santos@example.com',
      department: 'Computer Science',
      contact: '0917 000 0001',
    ),
    Faculty(
      name: 'Prof. Jose Reyes',
      email: 'jose.reyes@example.com',
      department: 'Information Technology',
      contact: '0917 000 0002',
    ),
    Faculty(
      name: 'Engr. Ana Cruz',
      email: 'ana.cruz@example.com',
      department: 'Network and Security',
      contact: '0917 000 0003',
    ),
  ];
}
