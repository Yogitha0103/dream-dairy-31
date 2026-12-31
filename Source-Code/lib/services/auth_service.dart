import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_account.dart';

/// Local offline-first authentication service for Dream Dairy.
/// Accounts are stored locally on the device so dream entries remain private per user.
class AuthService {
  static const _usersKey = 'dream_dairy_users_v1';
  static const _sessionKey = 'dream_dairy_session_v1';

  Future<UserAccount?> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionKey);
    if (raw == null || raw.isEmpty) return null;
    return UserAccount.fromJson(raw);
  }

  Future<UserAccount> continueAsGuest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, UserAccount.guest.toJson());
    return UserAccount.guest;
  }

  Future<UserAccount> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();
    final users = _readUsers(prefs);

    if (users.containsKey(normalizedEmail)) {
      throw Exception('An account with this email already exists.');
    }

    users[normalizedEmail] = {
      'name': name.trim(),
      'email': normalizedEmail,
      'password': _encodePassword(password),
    };

    await prefs.setString(_usersKey, jsonEncode(users));
    final account = UserAccount(name: name.trim(), email: normalizedEmail);
    await prefs.setString(_sessionKey, account.toJson());
    return account;
  }

  Future<UserAccount> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedEmail = email.trim().toLowerCase();
    final users = _readUsers(prefs);
    final record = users[normalizedEmail];

    if (record == null) {
      throw Exception('No account found for this email.');
    }
    if (record['password'] != _encodePassword(password)) {
      throw Exception('Incorrect password. Please try again.');
    }

    final account = UserAccount(
      name: record['name'] as String? ?? 'Dreamer',
      email: normalizedEmail,
    );
    await prefs.setString(_sessionKey, account.toJson());
    return account;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  Map<String, Map<String, dynamic>> _readUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(key, Map<String, dynamic>.from(value as Map)),
    );
  }

  String _encodePassword(String password) => base64Encode(utf8.encode(password));
}
