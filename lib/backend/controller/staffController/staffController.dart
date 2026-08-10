import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shop_aura/backend/controller/authController/authController.dart';
import 'package:shop_aura/backend/database/mongo_service.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:shop_aura/backend/models/client/userModel.dart';
import 'package:crypto/crypto.dart';

String hashPassword(String password) {
  return sha256.convert(utf8.encode(password)).toString();
}

Future<Response> getStaff(Request request) async {
  try {
    final staff = await MongoService.users.find().toList();

    final staffList = staff
        .where((user) => user["role"] == "staff")
        .map(
          (user) => {
            "_id": user["_id"].toHexString(),
            "name": user["name"] ?? "",
            "email": user["email"] ?? "",
            "phone": user["phone"] ?? "",
            "address": user["address"] ?? [],
            "profile_image": user["profile_image"] ?? "",
            "isActive": user["isActive"] ?? "Active",
            "isVerified": user["isVerified"] ?? false,
            "isBlocked": user["isBlocked"] ?? false,
            "department": user["department"] ?? "",
            "joinedAt": formatDate(user["createdAt"]),
          },
        )
        .toList();

    return Response.ok(
      jsonEncode(staffList),
      headers: {
        "Content-Type": "application/json",
      },
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({
        "success": false,
        "message": "Failed to get staff",
        "error": e.toString(),
      }),
      headers: {
        "Content-Type": "application/json",
      },
    );
  }
}

Future<Response> createStaff(Request request) async {
  try {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    final existing = await MongoService.users.findOne(
      where.eq("email", data["email"]),
    );

    if (existing != null) {
      return Response(
        400,
        body: jsonEncode({
          "success": false,
          "message": "Email already exists",
        }),
        headers: {
          "Content-Type": "application/json",
        },
      );
    }

    final staff = UserModel(
      name: data["name"],
      email: data["email"],
      phone: data["phone"],

      password: hashPassword(
        data["password"],
      ),

      // IMPORTANT
      address: List<String>.from(
        data["address"] ?? [],
      ),

      department: data["department"],

      wishList: [],

      profileImage: data["image"] ?? "",

      isActive: data["isActive"] ?? "Active",

      isVerified: data["isVerified"] ?? false,

      isBlocked: data["isBlocked"] ?? false,

      createdAt:
          DateTime.now().toUtc().toIso8601String(),

      role: "staff",
    );

    await MongoService.users.insertOne(
      staff.toJson(),
    );

    return Response.ok(
      jsonEncode({
        "success": true,
        "message": "Staff added successfully",
      }),
      headers: {
        "Content-Type": "application/json",
      },
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({
        "success": false,
        "message": "Failed to create staff",
        "error": e.toString(),
      }),
      headers: {
        "Content-Type": "application/json",
      },
    );
  }
}

Future<Response> updateStaff(Request request) async {
  try {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    if (data["_id"] == null) {
      return Response(
        400,
        body: jsonEncode({"success": false, "message": "Staff id is required"}),
        headers: {"Content-Type": "application/json"},
      );
    }

    final staffId = ObjectId.fromHexString(data["_id"]);

    final existingStaff = await MongoService.users.findOne(
      where.eq("_id", staffId),
    );

    if (existingStaff == null || existingStaff["role"] != "staff") {
      return Response(
        404,
        body: jsonEncode({"success": false, "message": "Staff not found"}),
        headers: {"Content-Type": "application/json"},
      );
    }

    // Check whether another user already uses this email
    if (data["email"] != null) {
      final emailExists = await MongoService.users.findOne(
        where.eq("email", data["email"]).ne("_id", staffId),
      );

      if (emailExists != null) {
        return Response(
          400,
          body: jsonEncode({
            "success": false,
            "message": "Email already exists",
          }),
          headers: {"Content-Type": "application/json"},
        );
      }
    }

    final updateData = <String, dynamic>{};

    if (data["name"] != null) {
      updateData["name"] = data["name"];
    }

    if (data["email"] != null) {
      updateData["email"] = data["email"];
    }

    if (data["phone"] != null) {
      updateData["phone"] = data["phone"];
    }

    if (data["address"] != null) {
      updateData["address"] = data["address"];
    }

    if (data["department"] != null) {
      updateData["department"] = data["department"];
    }

    if (data["image"] != null) {
      updateData["profileImage"] = data["image"];
    }

    if (data["isActive"] != null) {
      updateData["isActive"] = data["isActive"];
    }

    if (data["isVerified"] != null) {
      updateData["isVerified"] = data["isVerified"];
    }

    if (data["isBlocked"] != null) {
      updateData["isBlocked"] = data["isBlocked"];
    }

    // Update password only if a new password was supplied
    if (data["password"] != null &&
        data["password"].toString().trim().isNotEmpty) {
      updateData["password"] = hashPassword(data["password"]);
    }
    updateData["updatedAt"] = DateTime.now().toUtc().toIso8601String();

    await MongoService.users.updateOne(
      where.eq("_id", staffId),
      {
        r'$set':updateData
      }
    );

    return Response.ok(
      jsonEncode({"success": true, "message": "Staff updated successfully"}),
      headers: {"Content-Type": "application/json"},
    );
  } catch (e) {
    print(e);
    return Response.internalServerError(
      body: jsonEncode({
        "success": false,
        "message": "Failed to update staff",
        "error": e.toString(),
      }),
      headers: {"Content-Type": "application/json"},
    );
  }
}

Future<Response> deleteStaff(Request request) async {
  try {
    final body = await request.readAsString();
    final data = jsonDecode(body);
    print(data);
    // Check ID safely
    final id = data["_id"]?.toString();
    if (id == null || id.trim().isEmpty) {
      return Response(
        400,
        body: jsonEncode({
          "success": false,
          "message": "Staff id is required",
        }),
        headers: {
          "Content-Type": "application/json",
        },
      );
    }

    // Convert String ID to MongoDB ObjectId
    final staffId = ObjectId.fromHexString(id);

    // Check staff exists
    final isHave = await MongoService.users.findOne(
      where.eq("_id", staffId),
    );

    if (isHave == null || isHave["role"] != "staff") {
      return Response(
        404,
        body: jsonEncode({
          "success": false,
          "message": "Staff not found",
        }),
        headers: {
          "Content-Type": "application/json",
        },
      );
    }

    // Delete staff
    await MongoService.users.deleteOne(
      where.eq("_id", staffId),
    );

    return Response.ok(
      jsonEncode({
        "success": true,
        "message": "Staff deleted successfully",
      }),
      headers: {
        "Content-Type": "application/json",
      },
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({
        "success": false,
        "message": "Failed to delete staff",
        "error": e.toString(),
      }),
      headers: {
        "Content-Type": "application/json",
      },
    );
  }
}