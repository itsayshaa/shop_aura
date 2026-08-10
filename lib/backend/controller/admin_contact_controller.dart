import 'dart:convert';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:shelf/shelf.dart';
import '../services/admin_contact_service.dart';

class AdminContactController {
  // GET: /admin/contact/
  static Future<Response> getInquiries(Request request) async {
    try {
      final inquiries = await AdminContactService.getContactInquiries();
      final serialized = inquiries.map((inquiry) {
        final copy = Map<String, dynamic>.from(inquiry);
        if (copy['_id'] != null && copy['_id'] is ObjectId) {
          copy['id'] = (copy['_id'] as ObjectId).toHexString();
        }
        copy.remove('_id');
        if (copy['createdAt'] != null && copy['createdAt'] is DateTime) {
          copy['createdAt'] = (copy['createdAt'] as DateTime).toIso8601String();
        }
        return copy;
      }).toList();

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Contact inquiries fetched successfully',
          'data': serialized,
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  // POST: /contact/
  static Future<Response> addInquiry(Request request) async {
    try {
      final body = await request.readAsString();
      final json = jsonDecode(body);

      if (json is! Map<String, dynamic>) {
        return _badRequest('Invalid request body');
      }

      final name = json['name']?.toString().trim() ?? '';
      final email = json['email']?.toString().trim() ?? '';
      final subject = json['subject']?.toString().trim() ?? '';
      final message = json['message']?.toString().trim() ?? '';

      if (name.isEmpty || email.isEmpty || message.isEmpty) {
        return _badRequest('Name, Email, and Message are required fields.');
      }

      final newInquiry = {
        'name': name,
        'email': email,
        'subject': subject,
        'message': message,
        'status': 'pending',
        'replyNotes': '',
        'createdAt': DateTime.now(),
      };

      final newId = await AdminContactService.addContactInquiry(newInquiry);

      return Response(
        201,
        body: jsonEncode({
          'success': true,
          'message': 'Inquiry submitted successfully',
          'data': {'id': newId?.toHexString()},
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  // PATCH: /admin/contact/<id>
  static Future<Response> updateInquiry(Request request, String id) async {
    try {
      final body = await request.readAsString();
      final json = jsonDecode(body);

      if (json is! Map<String, dynamic>) {
        return _badRequest('Invalid request body');
      }

      final status = json['status']?.toString().trim() ?? 'pending';
      final replyNotes = json['replyNotes']?.toString().trim() ?? '';

      final targetId = ObjectId.parse(id);
      await AdminContactService.updateInquiryStatus(targetId, status, replyNotes);

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Inquiry updated successfully',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  // DELETE: /admin/contact/<id>
  static Future<Response> deleteInquiry(Request request, String id) async {
    try {
      final targetId = ObjectId.parse(id);
      await AdminContactService.deleteInquiry(targetId);

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Inquiry deleted successfully',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  static Response _badRequest(String message) {
    return Response(
      400,
      body: jsonEncode({'success': false, 'message': message}),
      headers: {'Content-Type': 'application/json'},
    );
  }

  static Response _serverError(Object error) {
    return Response(
      500,
      body: jsonEncode({
        'success': false,
        'message': 'Internal server error',
        'error': error.toString(),
      }),
      headers: {'Content-Type': 'application/json'},
    );
  }
}
