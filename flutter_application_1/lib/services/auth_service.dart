// lib/services/auth_service.dart
import 'package:uuid/uuid.dart';
import '../models/user.dart';
import 'local_storage_service.dart';

class AuthService {
  final LocalStorageService storage;
  final _uuid = Uuid();

  AuthService(this.storage);

  Future<User?> register(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    final users = storage.getUsers();
    if (users.any((u) => u['email'] == email)) return null; // already exists
    final user = User(
      id: _uuid.v4(),
      name: name,
      email: email,
      password: password,
      role: role,
    );
    users.add(user.toMap());
    await storage.saveUsers(users);
    return user;
  }

  User? login(String email, String password) {
    final users = storage.getUsers();
    final map = users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );
    if (map.isEmpty) return null;
    return User.fromMap(map);
  }

  // convenience
  User? findById(String id) {
    final map = storage.getUsers().firstWhere(
      (u) => u['id'] == id,
      orElse: () => {},
    );
    if (map.isEmpty) return null;
    return User.fromMap(map);
  }
}
