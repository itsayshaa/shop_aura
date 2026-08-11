import 'package:shelf_router/shelf_router.dart';
import 'package:shop_aura/backend/controller/staffController/staffController.dart';

class StaffRoutes{
  Router get router{
    final router = Router();
    router.get('/',getStaff);
    router.post('/create',createStaff);
    router.post('/update', updateStaff);
    router.delete('/delete', deleteStaff);
    return router;
  }
}