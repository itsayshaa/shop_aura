import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../controller/brandController/admin_brand_controller.dart';

class AdminBrandRoutes {
  Router get router {
    final router = Router();

    router.get('/', adminGetAllBrands);
    router.get('/search/<keyword>', adminSearchBrands);
    router.get('/<id>', adminGetBrand);
    router.post('/add', adminAddBrand);
    router.put('/<id>', adminUpdateBrand);
    router.delete('/<id>', adminDeleteBrand);
    router.patch('/<id>/status', adminUpdateBrandStatus);
    router.get('/<ignored|.*>', (Request request) {
      return Response(
        404,
        body: jsonEncode({
          'success': false,
          'message': 'Admin Brand Route Not Found',
        }),
        headers: {'Content-Type': 'application/json'},
      );
    });

    return router;
  }
}
