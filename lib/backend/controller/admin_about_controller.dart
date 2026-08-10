import 'dart:convert';
import 'package:shelf/shelf.dart';
import '../services/admin_about_service.dart';

class AdminAboutController {
  // GET: /admin/about/
  static Future<Response> getAbout(Request request) async {
    try {
      final about = await AdminAboutService.getAboutContent();
      final copy = Map<String, dynamic>.from(about)..remove('_id');
      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'About content fetched successfully',
          'data': copy,
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  // PUT: /admin/about/
  static Future<Response> updateAbout(Request request) async {
    try {
      final body = await request.readAsString();
      final json = jsonDecode(body);

      if (json is! Map<String, dynamic>) {
        return _badRequest('Invalid request body');
      }

      await AdminAboutService.updateAboutContent(json);

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'About content updated successfully',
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
