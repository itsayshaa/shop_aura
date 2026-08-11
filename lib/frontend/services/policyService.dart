import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_aura/main.dart';

class PolicyService {
  final baseUrl =Apiconfig.baseUrl;

  /// Get all policies
  Future<List<Map<String, dynamic>>> getPolicies() async {
  final response = await http.get(
    Uri.parse("$baseUrl/policies"),
    headers: {
      "Content-Type": "application/json",
    },
  );

  if (response.statusCode == 200) {
    final responseData = jsonDecode(response.body);

    final List<dynamic> policies = responseData['data'] ?? [];

    return policies
        .map((policy) => Map<String, dynamic>.from(policy))
        .toList();
  }

  throw Exception(
    "Failed to fetch policies: ${response.statusCode}",
  );
}
  /// Get policy by ID
  Future<Map<String, dynamic>?> getPolicyById(String id) async {
  final response = await http.get(
    Uri.parse("$baseUrl/policies/$id"),
    headers: {
      "Content-Type": "application/json",
    },
  );

  if (response.statusCode == 200) {
    final responseData = jsonDecode(response.body);

    if (responseData['data'] == null) {
      return null;
    }

    return Map<String, dynamic>.from(responseData['data']);
  }

  if (response.statusCode == 404) {
    return null;
  }

  throw Exception(
    "Failed to fetch policy: ${response.statusCode}",
  );
}
}