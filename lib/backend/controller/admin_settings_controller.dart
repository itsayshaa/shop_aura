import 'dart:convert';
import 'package:shelf/shelf.dart';
import '../services/admin_settings_service.dart';

class AdminSettingsController {
  // GET: /admin/settings/
  static Future<Response> getSettings(Request request) async {
    try {
      final settings = await AdminSettingsService.getSettings();
      final copy = Map<String, dynamic>.from(settings)..remove('_id');
      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Settings fetched successfully',
          'data': copy,
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return _serverError(e);
    }
  }

  // PUT: /admin/settings/
  static Future<Response> updateSettings(Request request) async {
    try {
      final body = await request.readAsString();
      final json = jsonDecode(body);

      if (json is! Map<String, dynamic>) {
        return _badRequest('Invalid request body');
      }

      await AdminSettingsService.updateSettings(json);

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Settings updated successfully',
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
