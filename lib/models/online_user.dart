class OnlineUser {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String company;

  OnlineUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.company,
  });

  factory OnlineUser.fromJson(Map<String, dynamic> json) {
    return OnlineUser(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      company: (json['company'] as Map<String, dynamic>)['name'] as String,
    );
  }
}
