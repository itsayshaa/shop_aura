import 'package:shelf_router/shelf_router.dart';
import '../../controller/admin_contact_controller.dart';

class ContactRoutes {
  Router get router {
    final router = Router();
    router.post('/', AdminContactController.addInquiry);
    return router;
  }
}
