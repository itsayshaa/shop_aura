import 'package:shelf_router/shelf_router.dart';
import '../../controller/admin_contact_controller.dart';

class AdminContactRoutes {
  Router get router {
    final router = Router();
    router.get('/', AdminContactController.getInquiries);
    router.patch('/<id>', AdminContactController.updateInquiry);
    router.delete('/<id>', AdminContactController.deleteInquiry);
    return router;
  }
}
