import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../controller/categoryController/admin_category_controller.dart';

class AdminCategoryRoutes {
  Router get router {
    final router = Router();
    router.get('/', adminGetAllCategories);
    router.get('/search/<keyword>', adminSearchCategories);
    router.get('/<id>', adminGetCategory);
    router.post('/add', adminAddCategory);
    router.put('/<id>', adminUpdateCategory);
    router.delete('/<id>', adminDeleteCategory);
    router.patch('/<id>/status', adminUpdateCategoryStatus);
    router.get('/<ignored|.*>', (Request request) {
      return Response(
        404,
        body: jsonEncode({
          'success': false,
          'message': 'Admin Category Route Not Found',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    });

    return router;
  }
}
