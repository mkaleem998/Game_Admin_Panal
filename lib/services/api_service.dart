import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class ApiService {
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.tokenKey);
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.tokenKey, token);
  }

  static Future<void> saveAdmin(Map<String, dynamic> admin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.adminKey, jsonEncode(admin));
  }

  static Future<Map<String, dynamic>?> getAdmin() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(AppConstants.adminKey);
    if (data == null) return null;
    return jsonDecode(data);
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove(AppConstants.adminKey);
  }

  // ---------- LOGIN ----------
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse(AppConstants.loginUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
        'device_info': 'Flutter App',
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      final token = data['data']['token'];
      final admin = data['data']['admin'];
      await saveToken(token);
      await saveAdmin(admin);
      return {'success': true, 'data': data['data']};
    }

    return {
      'success': false,
      'message': data['message'] ?? 'Login failed',
    };
  }

  // ---------- LOGOUT ----------
  static Future<void> logout() async {
    final token = await getToken();
    if (token != null) {
      try {
        await http.post(
          Uri.parse(AppConstants.logoutUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
      } catch (_) {}
    }
    await clearSession();
  }

  // ---------- GET with Auth ----------
  static Future<Map<String, dynamic>> get(String url) async {
    final token = await getToken();
    if (token == null) {
      return {'success': false, 'message': 'Not logged in'};
    }

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 401) {
      await clearSession();
      return {'success': false, 'message': 'Session expired', 'logout': true};
    }

    return data;
  }

  // ---------- MENU ----------
  static Future<Map<String, dynamic>> getMenu() async {
    return await get(AppConstants.menuUrl);
  }

  // ---------- DASHBOARD ----------
  static Future<Map<String, dynamic>> getDashboard() async {
    return await get(AppConstants.dashboardUrl);
  }
}
