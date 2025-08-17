enum RoleDoctor {
  doctor,
  admin,
  user;

  String get roleName {
    return 'ROLE_${name.toUpperCase()}';
  }

  static List<String> get roleNames =>
      values.map((role) => role.roleName).toList();
}

class DoctorResponse {
  DoctorResponse({
    required this.id,
    required this.name,
    required this.userName,
    required this.role,
  });

  final int id;
  final String name;
  final String userName;
  final String role;

  Map<String, dynamic> toJson() {
    return {
      'id': 'id',
      'name': name,
      'username': userName,
      'role': role,
    };
  }

  factory DoctorResponse.fromJson(Map<String, dynamic> json) {
    return DoctorResponse(
      id: json['id'],
      name: json['name'],
      userName: json['username'],
      role: json['role'] ?? '',
    );
  }
}
