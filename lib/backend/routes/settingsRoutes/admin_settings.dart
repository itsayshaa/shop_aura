import 'package:shelf_router/shelf_router.dart';
import '../../controller/admin_settings_controller.dart';

class AdminSettingsRoutes {
  Router get router {
    final router = Router();
    router.get('/', AdminSettingsController.getSettings);
    router.put('/', AdminSettingsController.updateSettings);
    return router;
  }
}
