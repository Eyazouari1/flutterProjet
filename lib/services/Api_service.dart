import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Simuler la base de données
  static final Map<String, Map<String, String>> users = {};

  // Inscription
  static Future<bool> register(String email, String password, String role) async {
    await Future.delayed(Duration(seconds: 1)); // Simuler le temps réseau
    if (users.containsKey(email)) return false;
    users[email] = {'password': password, 'role': role};
    return true;
  }

  // Connexion
  static Future<Map<String, String>?> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));
    if (!users.containsKey(email)) return null;
    if (users[email]!['password'] != password) return null;

    // Simuler un token JWT
    String token = "fake-jwt-token-${email}";
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);

    return {'token': token, 'role': users[email]!['role']!};
  }

  // Récupérer le token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt_token');
  }
}
