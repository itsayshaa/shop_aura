// lib/frontend/admin/service/customerService.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_aura/main.dart';

class CustomerService {
  CustomerService._();
  static final CustomerService instance = CustomerService._();

  Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt_token') ?? '';
    return {
      'Content-Type': 'application/json',
      if (token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<List<Map<String, dynamic>>> getCustomers() async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.get(
      Uri.parse('$baseUrl/admin/customer/'),
      headers: await _headers(),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load customers');
    }

    final List data = jsonDecode(response.body);
    // Return raw decoded customer maps. Caller can construct models as needed.
    return data.cast<Map<String, dynamic>>();
  }

  Future<String> toggleBlock(String id, bool isBlocked) async {
    final baseUrl = Apiconfig.baseUrl;
    final response = await http.post(
      Uri.parse('$baseUrl/admin/customer/$id/block'),
      headers: await _headers(),
      body: jsonEncode({'isBlocked': isBlocked}),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Failed to update customer');
    }
    return data['message'] ?? 'Updated';
  }
}