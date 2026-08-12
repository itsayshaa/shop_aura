import 'package:shelf_router/shelf_router.dart';

import '../../controller/policyController/policy_controller.dart';
import '../../services/admin_policy_service.dart';

Router policyRoutes() {
  final router = Router();

  final service = AdminPolicyService();

  final controller = PolicyController(service);


 
  router.get(
    '/',
    controller.getPolicies,
  );

  router.get(
    '/<id>',
    controller.getPolicyById,
  );

  router.post(
    '/',
    controller.createPolicy,
  );
  router.put(
    '/',
    controller.updatePolicies,
  );
  router.put(
    '/<id>',
    controller.updatePolicy,
  );

  router.delete(
    '/<id>',
    controller.deletePolicy,
  );

  return router;
}