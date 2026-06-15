class UserModel {
  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.password,
  });

  final int? id;
  final String fullName;
  final String email;
  final String password;

  factory UserModel.fromMap(Map<String, Object?> map) {
    return UserModel(
      id: map['id'] as int?,
      fullName: (map['full_name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      password: (map['password'] ?? '') as String,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'password': password,
    };
  }
}
