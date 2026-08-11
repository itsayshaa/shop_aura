import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../services/admin_policy_service.dart';

class PolicyController {
  final AdminPolicyService _service;

  PolicyController(this._service);

  Future<Response> getPolicies(Request request) async {
    try {
      final policies = await _service.getPolicies();

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Policies fetched successfully',
          'data': policies,
        }),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.internalServerError(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to fetch policies',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }

  Future<Response> getPolicyById(Request request) async {
    try {
      final id = request.params['id'];

      if (id == null || id.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Policy ID is required',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final policy = await _service.getPolicyById(id);

      if (policy == null) {
        return Response.notFound(
          jsonEncode({'success': false, 'message': 'Policy not found'}),
          headers: {'content-type': 'application/json'},
        );
      }

      return Response.ok(
        jsonEncode({
          'success': true,
          'message': 'Policy fetched successfully',
          'data': policy,
        }),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.internalServerError(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to fetch policy',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }

  Future<Response> createPolicy(Request request) async {
    try {
      final body = await request.readAsString();

      if (body.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Request body is empty',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final data = jsonDecode(body);

      if (data is! Map<String, dynamic>) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Invalid request body',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final id = data['id']?.toString();
      final title = data['title']?.toString();
      final description = data['description']?.toString();
      final icon = data['icon']?.toString();
      final content = data['content']?.toString();

      if (id == null ||
          id.isEmpty ||
          title == null ||
          title.isEmpty ||
          description == null ||
          icon == null ||
          content == null) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Required policy fields are missing',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      await _service.createPolicy(
        id: id,
        title: title,
        description: description,
        icon: icon,
        content: content,
      );

      return Response.ok(
        jsonEncode({'success': true, 'message': 'Policy created successfully'}),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.badRequest(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to create policy',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }

  Future<Response> updatePolicy(Request request) async {
    try {
      final id = request.params['id'];

      if (id == null || id.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Policy ID is required',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final body = await request.readAsString();

      if (body.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Request body is empty',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final data = jsonDecode(body);

      if (data is! Map<String, dynamic>) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Invalid request body',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final content = data['content']?.toString();

      if (content == null) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Policy content is required',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final updated = await _service.updatePolicy(id: id, content: content);

      if (!updated) {
        return Response.notFound(
          jsonEncode({'success': false, 'message': 'Policy not found'}),
          headers: {'content-type': 'application/json'},
        );
      }

      return Response.ok(
        jsonEncode({'success': true, 'message': 'Policy updated successfully'}),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.badRequest(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to update policy',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }

  Future<Response> updatePolicies(Request request) async {
    try {
      final body = await request.readAsString();

      if (body.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Request body is empty',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final data = jsonDecode(body);

      if (data is! Map<String, dynamic>) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Invalid request body',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final rawPolicies = data['policies'];

      if (rawPolicies is! List) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Policies list is required',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final policies = rawPolicies
          .whereType<Map>()
          .map((policy) => Map<String, dynamic>.from(policy))
          .toList();

      await _service.updatePolicies(policies);

      return Response.ok(
        jsonEncode({'success': true, 'message': 'Policies saved successfully'}),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.badRequest(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to save policies',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }
  Future<Response> deletePolicy(Request request) async {
    try {
      final id = request.params['id'];

      if (id == null || id.isEmpty) {
        return Response.badRequest(
          body: jsonEncode({
            'success': false,
            'message': 'Policy ID is required',
          }),
          headers: {'content-type': 'application/json'},
        );
      }

      final deleted = await _service.deletePolicy(id);

      if (!deleted) {
        return Response.notFound(
          jsonEncode({'success': false, 'message': 'Policy not found'}),
          headers: {'content-type': 'application/json'},
        );
      }

      return Response.ok(
        jsonEncode({'success': true, 'message': 'Policy deleted successfully'}),
        headers: {'content-type': 'application/json'},
      );
    } catch (e) {
      return Response.badRequest(
        body: jsonEncode({
          'success': false,
          'message': 'Failed to delete policy',
          'error': e.toString(),
        }),
        headers: {'content-type': 'application/json'},
      );
    }
  }
}
