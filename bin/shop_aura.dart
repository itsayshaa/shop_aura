import 'dart:io';
import 'package:shop_aura/backend/database/mongo_service.dart';
import 'package:shop_aura/backend/routes/authRoutes/auth.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:shop_aura/backend/routes/categoryRoutes/category.dart';
import 'package:shop_aura/backend/routes/couponRoutes/coupon.dart';
import 'package:shop_aura/backend/routes/customerRoutes/admin_customer.dart';
import 'package:shop_aura/backend/routes/ordersRoutes/ordersRoute.dart';
import 'package:shop_aura/backend/routes/productRoutes/product.dart';
import 'package:shop_aura/backend/routes/cartRoutes/cartRoutes.dart';
import 'package:shop_aura/backend/routes/productRoutes/admin_product.dart';
import 'package:shop_aura/backend/routes/categoryRoutes/admin_category.dart';
import 'package:shop_aura/backend/routes/brandRoutes/admin_brand.dart';
import 'package:shop_aura/backend/routes/bannerRoutes/admin_banner.dart';
import 'package:shop_aura/backend/routes/staffRoutes/staff.dart';
import 'package:shop_aura/backend/routes/wishlistRoutes/wishlist.dart';
import 'package:shop_aura/backend/routes/orderRoutes/order.dart';
import 'package:shop_aura/backend/routes/order_routes.dart';
<<<<<<< HEAD
import 'package:shop_aura/backend/routes/reviewRoutes/admin_review.dart';
import 'package:shop_aura/backend/routes/policyRoutes/policy_routes.dart';
=======
import 'package:shop_aura/backend/routes/settingsRoutes/admin_settings.dart';
import 'package:shop_aura/backend/routes/aboutRoutes/admin_about.dart';
import 'package:shop_aura/backend/routes/contactRoutes/admin_contact.dart';
import 'package:shop_aura/backend/routes/contactRoutes/contact.dart';
>>>>>>> 4ea352c1dafc272c350b66f6485056fd4781a6bf

Future<void> main() async {
  await MongoService.connect();
  print(MongoService.db.isConnected);
  final router = Router();

  router.mount('/auth/', AuthRoutes().router.call);
  router.mount('/category/', CategoryRoutes().router.call);
  router.mount('/product/', ProductRoutes().router.call);
  router.mount('/admin/product/', AdminProductRoutes().router.call);
  router.mount('/admin/category/', AdminCategoryRoutes().router.call);
  router.mount('/admin/brand/', AdminBrandRoutes().router.call);
  router.mount('/admin/banner/', adminBannerRouter.call);
  router.mount('/admin/customer/', AdminCustomerRoutes().router.call);
  router.mount('/cart/', Cartroutes().router.call);
  router.mount('/wishlist/', WishlistRoutes().router.call);
  router.mount('/order/', OrderRoutes().router.call);
  router.mount('/orders/', Ordersroute().router.call);
  router.mount('/coupon/', CouponRoutes().router.call);
  router.mount('/staff/', StaffRoutes().router.call);
<<<<<<< HEAD
  router.mount('/review/', AdminReviewRoutes().router.call);
  router.mount('/admin/policy/', policyRoutes().call);

=======
  router.mount('/admin/settings/', AdminSettingsRoutes().router.call);
  router.mount('/admin/about/', AdminAboutRoutes().router.call);
  router.mount('/admin/contact/', AdminContactRoutes().router.call);
  router.mount('/contact/', ContactRoutes().router.call);
>>>>>>> 4ea352c1dafc272c350b66f6485056fd4781a6bf
  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(corsHeader())
      .addHandler(router.call);

  final server = await shelf_io.serve(handler, InternetAddress.anyIPv4, 5000);
  print("Server running on http://${server.address.host}:${server.port}");
}

Middleware corsHeader() {
  return createMiddleware(
    requestHandler: (Request request) {
      if (request.method == "OPTIONS") {
        return Response.ok(
          '',
          headers: {
            'Access-Control-Allow-Origin': '*',
            'Access-Control-Allow-Headers':
                'Origin, Content-Type, Accept, Authorization',
            'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
          },
        );
      }
      return null;
    },
    responseHandler: (Response response) {
      return response.change(
        headers: {
          ...response.headers,
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
          'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
        },
      );
    },
  );
}
