// lib/backend/routes/customerRoutes/admin_customer.dart
import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../controller/customerController/admin_customer_controller.dart';

class AdminCustomerRoutes {
  Router get router {
    final router = Router();

    router.get('/', adminGetAllCustomers);
    router.post('/<id>/block', adminToggleCustomerBlock);

    router.get('/<ignored|.*>', (Request request) {
      return Response(
        404,
        body: jsonEncode({
          'success': false,
          'message': 'Admin Customer Route Not Found',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    });

    return router;
  }
}