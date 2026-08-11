import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_aura/main.dart';

class AboutService {
  AboutService._();
  static final AboutService instance = AboutService._();

  Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token') ?? '';
    return {
      'Content-Type': 'application/json',
      if (token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> getAboutContent() async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.get(
      Uri.parse('$baseUrl/admin/about/'),
      headers: await _headers(),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to load about content');
    }

    return Map<String, dynamic>.from(data['data']);
  }

  Future<void> updateAboutContent(Map<String, dynamic> aboutContent) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.put(
      Uri.parse('$baseUrl/admin/about/'),
      headers: await _headers(),
      body: jsonEncode(aboutContent),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to update about content');
    }
  }
}
