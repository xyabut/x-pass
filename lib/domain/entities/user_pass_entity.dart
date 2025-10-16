class UserPassEntity {
  final String id;
  final String username;
  final String password;
  final String type;
  final String category;
  final String createdAt;

  UserPassEntity({
    required this.id,
    required this.username,
    required this.password,
    required this.type,
    required this.category,
    required this.createdAt
  });
}
