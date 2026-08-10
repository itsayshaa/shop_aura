import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_aura/main.dart';

class ContactService {
  ContactService._();
  static final ContactService instance = ContactService._();

  Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token') ?? '';
    return {
      'Content-Type': 'application/json',
      if (token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  // Admin: Get all customer inquiries
  Future<List<Map<String, dynamic>>> getInquiries() async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.get(
      Uri.parse('$baseUrl/admin/contact/'),
      headers: await _headers(),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to load contact inquiries');
    }

    final List list = data['data'];
    return list.cast<Map<String, dynamic>>();
  }

  // Admin: Respond to or update inquiry status
  Future<void> updateInquiry(String id, String status, String replyNotes) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.patch(
      Uri.parse('$baseUrl/admin/contact/$id'),
      headers: await _headers(),
      body: jsonEncode({
        'status': status,
        'replyNotes': replyNotes,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to update inquiry');
    }
  }

  // Admin: Delete an inquiry
  Future<void> deleteInquiry(String id) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.delete(
      Uri.parse('$baseUrl/admin/contact/$id'),
      headers: await _headers(),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to delete inquiry');
    }
  }

  // Public: Submit a contact message
  Future<void> submitInquiry(String name, String email, String subject, String message) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.post(
      Uri.parse('$baseUrl/contact/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'subject': subject,
        'message': message,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 201 && response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to submit contact message');
    }
  }
}
