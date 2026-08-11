import 'package:shelf_router/shelf_router.dart';
import '../../controller/admin_about_controller.dart';

class AdminAboutRoutes {
  Router get router {
    final router = Router();
    router.get('/', AdminAboutController.getAbout);
    router.put('/', AdminAboutController.updateAbout);
    return router;
  }
}
