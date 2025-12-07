// lib/models/user.dart
import 'dart:convert';

enum UserRole { client, owner }

class User {
  final String id;
  final String name;
  final String email;
  final String password; // For demo only — never store plaintext in prod.
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'password': password,
    'role': role.toString(),
  };

  factory User.fromMap(Map<String, dynamic> m) => User(
    id: m['id'],
    name: m['name'],
    email: m['email'],
    password: m['password'],
    role: m['role'].toString().contains('owner')
        ? UserRole.owner
        : UserRole.client,
  );

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));
}
