// lib/services/local_storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const _usersKey = 'users_v1';
  static const _venuesKey = 'venues_v1';
  static const _bookingsKey = 'bookings_v1';

  final SharedPreferences prefs;
  LocalStorageService(this.prefs);

  List<Map<String, dynamic>> _readList(String key) {
    final s = prefs.getString(key);
    if (s == null) return [];
    final List<dynamic> l = json.decode(s);
    return List<Map<String, dynamic>>.from(l);
  }

  Future<void> _writeList(String key, List<Map<String, dynamic>> list) async {
    await prefs.setString(key, json.encode(list));
  }

  // Generic getters
  List<Map<String, dynamic>> getUsers() => _readList(_usersKey);
  List<Map<String, dynamic>> getVenues() => _readList(_venuesKey);
  List<Map<String, dynamic>> getBookings() => _readList(_bookingsKey);

  Future<void> saveUsers(List<Map<String, dynamic>> users) =>
      _writeList(_usersKey, users);
  Future<void> saveVenues(List<Map<String, dynamic>> venues) =>
      _writeList(_venuesKey, venues);
  Future<void> saveBookings(List<Map<String, dynamic>> bookings) =>
      _writeList(_bookingsKey, bookings);
}
