import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_aura/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class Authservice extends ChangeNotifier {
  Authservice._internal();
  static final Authservice instance = Authservice._internal();

  bool _isLoggedIn = false;
  String? _userName;
  String? _userEmail;

  bool get isLoggedIn => _isLoggedIn;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get baseurl => Apiconfig.baseUrl;

  Future<bool> login({required String email, required String password}) async {
    try {
      final response = await http.post(
        Uri.parse("$baseurl/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      Map<String, dynamic> body;
      try {
        body = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        throw Exception("Unexpected server response");
      }

      // Require a real 200 AND a valid user payload — not an OR.
      if (response.statusCode == 200 && body["user"] != null) {
        final user = body["user"] as Map<String, dynamic>;
        final token = body["token"] ?? "";
        final userName = user["name"] ?? "";
        final userEmail = user["email"] ?? "";
        final userPhone = user["phone"] ?? "";
        final role = user["role"] ?? "USER";
        final userId = user["id"]?.toString() ?? "";

        String joinedAt = "";
        final createdAt = user["createdAt"];
        if (createdAt != null) {
          try {
            joinedAt = DateFormat('MMMM d, yyyy').format(DateTime.parse(createdAt));
          } catch (_) {
            joinedAt = "";
          }
        }

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("userId", userId);
        await prefs.setString("jwt_token", token);
        await prefs.setString("user_name", userName);
        await prefs.setString("user_email", userEmail);
        await prefs.setString("user_phone", userPhone);
        await prefs.setString("createdAt", joinedAt);
        await prefs.setString("user_role", role);

        _isLoggedIn = true;
        _userName = userName;   // ✅ fixed: was body["name"]
        _userEmail = userEmail; // ✅ fixed: was body["email"]
        notifyListeners();
        return true;
      }

      final message = body["message"] ?? "Invalid email or password";
      throw Exception(message);
    } catch (e) {
      debugPrint("error $e");
      rethrow;
    }
  }

  static Future<bool> isLogged() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");
    return token != null && token.isNotEmpty;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("jwt_token");
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseurl/auth/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        }),
      );

      Map<String, dynamic>? body;
      try {
        body = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (_) {
        body = null;
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw Exception(body?["message"] ?? "Registration failed");
      }
    } catch (e) {
      debugPrint("Error registering: $e");
      rethrow;
    }
  }

  static Future<void> logOut(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("jwt_token");
    await prefs.remove("user_name");
    await prefs.remove("user_email");
    await prefs.remove("user_phone");
    await prefs.remove("userId");
    await prefs.remove("createdAt");
    await prefs.remove("user_role");
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ShopAuraApp()));
  }

  static Future<bool> updateProfile({required String name, required String phone}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("jwt_token");

      final response = await http.put(
        Uri.parse("${Apiconfig.baseUrl}/auth/profile"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"name": name, "phone": phone}),
      );

      if (response.statusCode == 200) {
        await prefs.setString("user_name", name);
        await prefs.setString("user_phone", phone);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Error updating profile: $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> fetchCustomers() async {
    try {
      final response = await http.get(
        Uri.parse("$baseurl/auth/users"),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(list);
      }
      throw Exception("Failed to load customers");
    } catch (e) {
      debugPrint("Error fetching customers: $e");
      rethrow;
    }
  }

  Future<bool> toggleBlockCustomer({required String email, required bool isBlocked}) async {
    try {
      final response = await http.put(
        Uri.parse("$baseurl/auth/users/block"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "isBlocked": isBlocked}),
      );
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body["success"] == true;
      }
      return false;
    } catch (e) {
      debugPrint("Error toggling block status: $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> fetchStaff() async {
    try {
      final response = await http.get(
        Uri.parse("$baseurl/auth/staff"),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(list);
      }
      throw Exception("Failed to load staff");
    } catch (e) {
      debugPrint("Error fetching staff: $e");
      rethrow;
    }
  }

  Future<bool> createStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String department,
    required String isActive,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseurl/auth/staff"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
          "department": department,
          "isActive": isActive,
        }),
      );
      final body = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return body["success"] == true;
      }
      throw Exception(body["message"] ?? "Failed to create staff");
    } catch (e) {
      debugPrint("Error creating staff: $e");
      rethrow;
    }
  }

  Future<bool> updateStaff({
    required String name,
    required String email,
    required String phone,
    String? password,
    required String department,
    required String isActive,
  }) async {
    try {
      final body = {
        "name": name,
        "email": email,
        "phone": phone,
        "department": department,
        "isActive": isActive,
      };
      if (password != null && password.isNotEmpty) {
        body["password"] = password;
      }

      final response = await http.put(
        Uri.parse("$baseurl/auth/staff"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );
      final resBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return resBody["success"] == true;
      }
      throw Exception(resBody["message"] ?? "Failed to update staff");
    } catch (e) {
      debugPrint("Error updating staff: $e");
      rethrow;
    }
  }

  Future<bool> deleteStaff({required String email}) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseurl/auth/staff"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );
      final body = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return body["success"] == true;
      }
      throw Exception(body["message"] ?? "Failed to delete staff");
    } catch (e) {
      debugPrint("Error deleting staff: $e");
      return false;
    }
  }
}