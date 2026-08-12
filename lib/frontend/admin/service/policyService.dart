import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_aura/frontend/client/screens/widgets/home/home_header.dart';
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
      final data = jsonDecode(response.body);
      print(data);
      final List<dynamic> policies = data["data"] ?? [];
      return policies.map((policy) => Map<String, dynamic>.from(policy)).toList();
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

    print("POLICY RESPONSE: $responseData");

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
  /// Create policy
  Future<bool> createPolicy({
    required String id,
    required String title,
    required String description,
    required String icon,
    required String content,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/policies"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "id": id,
        "title": title,
        "description": description,
        "icon": icon,
        "content": content,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    throw Exception(
      "Failed to create policy: ${response.statusCode}",
    );
  }

  /// Update single policy
  Future<bool> updatePolicy({
    required String id,
    required String content,
  }) async {
    final response = await http.put(
      Uri.parse("$baseUrl/policies/$id"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "content": content,
      }),
    );

    if (response.statusCode == 200) {
      return true;
    }

    if (response.statusCode == 404) {
      return false;
    }

    throw Exception(
      "Failed to update policy: ${response.statusCode}",
    );
  }

  /// Update multiple policies
  Future<bool> updatePolicies(
    List<Map<String, dynamic>> policies,
  ) async {
    final response = await http.put(
      Uri.parse("$baseUrl/policies/bulk"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "policies": policies,
      }),
    );

    if (response.statusCode == 200) {
      return true;
    }

    throw Exception(
      "Failed to update policies: ${response.statusCode}",
    );
  }

  /// Delete policy
  Future<bool> deletePolicy(String id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/policies/$id"),
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return true;
    }

    if (response.statusCode == 404) {
      return false;
    }

    throw Exception(
      "Failed to delete policy: ${response.statusCode}",
    );
  }
}