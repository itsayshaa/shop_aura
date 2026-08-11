import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_aura/main.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token') ?? '';
    return {
      'Content-Type': 'application/json',
      if (token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> getSettings() async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.get(
      Uri.parse('$baseUrl/admin/settings/'),
      headers: await _headers(),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to load settings');
    }

    return Map<String, dynamic>.from(data['data']);
  }

  Future<void> updateSettings(Map<String, dynamic> settings) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.put(
      Uri.parse('$baseUrl/admin/settings/'),
      headers: await _headers(),
      body: jsonEncode(settings),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to update settings');
    }
  }
}
