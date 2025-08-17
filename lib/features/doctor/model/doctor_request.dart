class DoctorRequest {
  DoctorRequest({
    required this.name,
    required this.userName,
    required this.password,
    required this.role,
    this.isPasswordUpdated = 'false',
  });

  final String name;
  final String userName;
  final String password;
  final String role;
  final String isPasswordUpdated;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': userName,
      'password': password,
      'role': role,
      'isPasswordUpdated': isPasswordUpdated,
    };
  }

  factory DoctorRequest.fromJson(Map<String, dynamic> json) {
    return DoctorRequest(
      name: json['name'],
      userName: json['username'],
      password: json['password'],
      role: json['role'] ?? '',
      isPasswordUpdated: json['isPasswordUpdated'] ?? 'false',
    );
  }
}
