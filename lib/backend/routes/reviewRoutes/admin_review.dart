import 'package:shelf_router/shelf_router.dart';

import 'package:shop_aura/backend/controller/reviewController/admin_review_controller.dart';
import 'package:shop_aura/backend/services/admin_review_service.dart';

class AdminReviewRoutes {
  final Router router = Router();

  late final AdminReviewService _service;
  late final AdminReviewController _controller;

  AdminReviewRoutes() {
    _service = AdminReviewService();
    _controller = AdminReviewController(_service);

    _setupRoutes();
  }

  void _setupRoutes() {
 
    router.get(
      '/reviews',
      (request) async {
        return _controller.getAllReviews();
      },
    );

  
    router.get(
      '/reviews/<id>',
      (request, String id) async {
        return _controller.getReviewById(id);
      },
    );

    router.post(
      '/reviews',
      (request) async {
        // We will connect request body parsing here
        // when the service/controller API is finalized.
        return _controller.createReview({});
      },
    );

    router.put(
      '/reviews/<id>',
      (request, String id) async {
        return _controller.updateReview(
          id,
          {},
        );
      },
    );

    router.patch(
      '/reviews/<id>/status',
      (request, String id) async {
        // Status will be read from request body
        // after JSON body handling is connected.
        return _controller.changeStatus(
          id,
          'pending',
        );
      },
    );

    router.delete(
      '/reviews/<id>',
      (request, String id) async {
        return _controller.deleteReview(id);
      },
    );

    router.patch(
      '/reviews/<id>/publish',
      (request, String id) async {
        return _controller.publishReview(id);
      },
    );


    router.patch(
      '/reviews/<id>/hide',
      (request, String id) async {
        return _controller.hideReview(id);
      },
    );

  
    router.patch(
      '/reviews/<id>/pending',
      (request, String id) async {
        return _controller.setPending(id);
      },
    );

   
    router.get(
      '/search',
      (request) async {
        final query =
            request.url.queryParameters['query'] ?? '';

        return _controller.searchReviews(query);
      },
    );

 
    router.get(
      '/status/<status>',
      (request, String status) async {
        return _controller.filterByStatus(status);
      },
    );

   
    router.get(
      '/rating/<rating>',
      (request, String rating) async {
        final value = double.tryParse(rating);

        if (value == null) {
          return {
            'success': false,
            'message': 'Invalid rating',
          };
        }

        return _controller.filterByRating(value);
      },
    );

   
    router.get(
      '/statistics',
      (request) async {
        return _controller.getStatistics();
      },
    );
  }
}