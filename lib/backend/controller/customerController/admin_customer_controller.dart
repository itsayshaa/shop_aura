import 'dart:convert';

import 'package:mongo_dart/mongo_dart.dart';
import 'package:shelf/shelf.dart';
import 'package:shop_aura/backend/database/mongo_service.dart';



const Map<String, String> _jsonHeaders = {
  'Content-Type': 'application/json',
};

Map<String, dynamic> _customerResponse(Map<String, dynamic> user) {
  return {
    '_id': (user['_id'] as ObjectId).toHexString(),
    'name': user['name'],
    'email': user['email'],
    'phone': user['phone'],
    'address': user['address'],
    'isVerified': user['isVerified'],
    'isBlocked': user['isBlocked'],
    'isActive': user['isActive'],
    'createdAt': user['createdAt'],
  };
}

// GET: /admin/customer/
Future<Response> adminGetAllCustomers(Request request) async {
  try {
    final users = await MongoService.users
        .find(where.eq('role', 'user'))
        .toList();

    return Response.ok(
      jsonEncode(users.map(_customerResponse).toList()),
      headers: _jsonHeaders,
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({'success': false, 'message': e.toString()}),
      headers: _jsonHeaders,
    );
  }
}

// PATCH: /admin/customer/<id>/block
Future<Response> adminToggleCustomerBlock(Request request, String id) async {
  try {
    if (ObjectId.tryParse(id) == null) {
      return Response(
        400,
        body: jsonEncode({'success': false, 'message': 'Invalid customer ID'}),
        headers: _jsonHeaders,
      );
    }

    final body = await request.readAsString();
    final data = jsonDecode(body) as Map<String, dynamic>;

    if (data['isBlocked'] is! bool) {
      return Response(
        400,
        body: jsonEncode({
          'success': false,
          'message': 'isBlocked must be true or false',
        }),
        headers: _jsonHeaders,
      );
    }

    await MongoService.users.updateOne(
      where.id(ObjectId.fromHexString(id)),
      modify.set('isBlocked', data['isBlocked']),
    );

    return Response.ok(
      jsonEncode({'success': true, 'message': 'Customer status updated'}),
      headers: _jsonHeaders,
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({'success': false, 'message': e.toString()}),
      headers: _jsonHeaders,
    );
  }
}