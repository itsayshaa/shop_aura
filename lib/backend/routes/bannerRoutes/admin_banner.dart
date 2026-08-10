import 'package:shelf_router/shelf_router.dart';

import '../../controller/admin_banner_controller.dart';

final Router adminBannerRouter = Router()
  ..get(
    '/',
    AdminBannerController.getAllBanners,
  )
  ..post(
    '/',
    AdminBannerController.addBanner,
  )
  ..get(
    '/location/<location>',
    AdminBannerController.getBannersByLocation,
  )
  ..get(
    '/<id>',
    AdminBannerController.getBannerById,
  )
  ..put(
    '/<id>',
    AdminBannerController.updateBanner,
  )
  ..delete(
    '/<id>',
    AdminBannerController.deleteBanner,
  )
  ..patch(
    '/<id>/status',
    AdminBannerController.updateBannerStatus,
  );