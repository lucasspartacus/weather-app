import 'dart:convert';
import 'package:crypto/crypto.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  final Map<String, String> _users = {
    "email": _hashPassword("Password@123"),
  };

  static String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  bool authenticate(String username, String password) {
    final hashedInput = _hashPassword(password);
    final storedHash = _users[username];
    if (storedHash == null) return false;
    return _constantTimeCompare(storedHash, hashedInput);
  }

  bool register(String username, String password) {
    if (_users.containsKey(username)) return false;
    _users[username] = _hashPassword(password);
    return true;
  }

  static bool _constantTimeCompare(String a, String b) {
    if (a.length != b.length) return false;
    var result = 0;
    for (var i = 0; i < a.length; i++) {
      result |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return result == 0;
  }
}
