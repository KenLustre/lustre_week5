class Programme {
  final String code;
  final String name;
  final int students;

  const Programme(this.code, this.name, this.students);

  static const all = [
    Programme('BSIT-NS', 'Network and Security', 120),
    Programme('BSIT-WM', 'Web and Mobile Development', 150),
    Programme('BSCS-DS', 'Data Science', 100),
    Programme('BSCS-SE', 'Software Engineering', 90),
  ];
}
