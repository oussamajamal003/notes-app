import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:notes_application/models/user.dart';
import 'package:notes_application/models/note_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends ChangeNotifier {
  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<void> checkLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('loggedInEmail');
    if (savedEmail != null) {
      final user =
          NoteDatabase.isar.users.where().emailEqualTo(savedEmail).findFirst();
      if (user != null) {
        _currentUser = user;
      }
    }
    notifyListeners();
  }

  Future<String?> registerUser(
    String username,
    String email,
    String password,
  ) async {
    final existingUser =
        NoteDatabase.isar.users.where().emailEqualTo(email).findFirst();
    if (existingUser != null) {
      return "Email already in use";
    }

    final user =
        User()
          ..id = NoteDatabase.isar.users.autoIncrement()
          ..email = email
          ..username = username
          ..passwordHash = _hashPassword(password);

    NoteDatabase.isar.write((isar) {
      isar.users.put(user);
    });

    _currentUser = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('loggedInEmail', user.email);
    notifyListeners();
    return null;
  }

  Future<String?> loginUser(String email, String password) async {
    final user =
        NoteDatabase.isar.users.where().emailEqualTo(email).findFirst();
    if (user == null) {
      return "User not found";
    }

    final hash = _hashPassword(password);
    if (user.passwordHash != hash) {
      return "Incorrect password";
    }

    _currentUser = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('loggedInEmail', user.email);
    notifyListeners();
    return null;
  }

  Future<void> logoutUser() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('loggedInEmail');
    notifyListeners();
  }
}
