import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../controller/productController/admin_product_controller.dart';

class AdminProductRoutes {
  Router get router {
    final router = Router();

    router.get('/', adminGetProducts);
    router.get('/search/<keyword>', adminSearchProducts);
    router.post('/add', adminAddProduct);
    router.patch('/<id>/status', adminUpdateProductStatus);
    router.put('/<id>', adminUpdateProduct);
    router.delete('/<id>', adminDeleteProduct);
    router.get('/<id>', adminGetProduct);
    router.all('/<ignored|.*>', (Request request) {
      return Response(
        404,
        body: jsonEncode({
          'success': false,
          'message': 'Admin Product Route Not Found',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    });

    return router;
  }
}
