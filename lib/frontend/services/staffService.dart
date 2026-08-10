import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shop_aura/backend/models/client/userModel.dart';
import 'package:shop_aura/main.dart';

class Staffservice extends ChangeNotifier {
  Staffservice._internal();

  static final Staffservice instance = Staffservice._internal();

  static final String baseUrl = Apiconfig.baseUrl;

  bool _isLoading = false;

  List<UserModel> _staffs = [];

  List<UserModel> get staffs => _staffs;

  bool get isLoading => _isLoading;

  Future<String?> getStaff() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse("$baseUrl/staff/"),
        headers: {
          "Content-Type": "application/json",
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        return data["message"] ?? "Failed to get staff";
      }

      _staffs = (data as List)
          .map(
            (item) => UserModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList();

      notifyListeners();

      return null;
    } catch (e) {
      debugPrint("Get staff error: $e");
      return "Something went wrong";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> createStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
    required List<String> address,
    String? department,
    String? image,
    String isActive = "Active",
    bool isVerified = false,
    bool isBlocked = false,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/staff/create"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
          "address": address,
          "department": department,
          "image": image,
          "isActive": isActive,
          "isVerified": isVerified,
          "isBlocked": isBlocked,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        return data["message"] ?? "Failed to create staff";
      }

      await getStaff();

      return null;
    } catch (e) {
      debugPrint("Create staff error: $e");
      return "Something went wrong";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> updateStaff({
    required String id,
    String? name,
    String? email,
    String? phone,
    String? password,
    List<String>? address,
    String? department,
    String? image,
    String? isActive,
    bool? isVerified,
    bool? isBlocked,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final body = <String, dynamic>{
        "_id": id,
      };

      if (name != null) body["name"] = name;
      if (email != null) body["email"] = email;
      if (phone != null) body["phone"] = phone;
      if (password != null && password.trim().isNotEmpty) {
        body["password"] = password;
      }
      if (address != null) body["address"] = address;
      if (department != null) body["department"] = department;
      if (image != null) body["image"] = image;
      if (isActive != null) body["isActive"] = isActive;
      if (isVerified != null) body["isVerified"] = isVerified;
      if (isBlocked != null) body["isBlocked"] = isBlocked;

      final response = await http.post(
        Uri.parse("$baseUrl/staff/update"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        return data["message"] ?? "Failed to update staff";
      }

      await getStaff();

      return null;
    } catch (e) {
      debugPrint("Update staff error: $e");
      return "Something went wrong";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> deleteStaff(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/staff/delete"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "id": id,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        return data["message"] ?? "Failed to delete staff";
      }

      _staffs.removeWhere(
        (staff) => staff.id == id,
      );

      notifyListeners();

      return null;
    } catch (e) {
      debugPrint("Delete staff error: $e");
      return "Something went wrong";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}