class User {
  User({
    required this.id,
    required this.userName,
    required this.roles,
  });

  final String id;
  final String userName;
  final List<String> roles;

  @override
  String toString() {
    return '(name: $id, userName: $userName)';
  }
}
