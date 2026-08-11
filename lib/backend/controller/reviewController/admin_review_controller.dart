import 'package:shop_aura/backend/services/admin_review_service.dart';

class AdminReviewController {
  final AdminReviewService _service;

  AdminReviewController(
    this._service,
  );

  // ============================================================
  // GET ALL REVIEWS
  // ============================================================

  Future<Map<String, dynamic>>
      getAllReviews() async {
    try {
      final reviews =
          await _service.getAllReviews();

      return {
        'success': true,
        'message':
            'Reviews fetched successfully',
        'data': reviews,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to fetch reviews',
        'error': e.toString(),
        'data':
            <Map<String, dynamic>>[],
      };
    }
  }

  // ============================================================
  // GET REVIEW BY ID
  // ============================================================

  Future<Map<String, dynamic>>
      getReviewById(
    String id,
  ) async {
    try {
      final review =
          await _service.getReviewById(id);

      if (review == null) {
        return {
          'success': false,
          'message': 'Review not found',
          'data': null,
        };
      }

      return {
        'success': true,
        'message':
            'Review fetched successfully',
        'data': review,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to fetch review',
        'error': e.toString(),
        'data': null,
      };
    }
  }

  // ============================================================
  // CREATE REVIEW
  // ============================================================

  Future<Map<String, dynamic>>
      createReview(
    Map<String, dynamic> data,
  ) async {
    try {
      final review =
          await _service.createReview(data);

      return {
        'success': true,
        'message':
            'Review created successfully',
        'data': review,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to create review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // UPDATE REVIEW
  // ============================================================

  Future<Map<String, dynamic>>
      updateReview(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final updated =
          await _service.updateReview(
        id,
        data,
      );

      if (!updated) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review updated successfully',
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to update review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // CHANGE STATUS
  // ============================================================

  Future<Map<String, dynamic>>
      changeStatus(
    String id,
    String status,
  ) async {
    try {
      const allowedStatuses = [
        'published',
        'pending',
        'hidden',
      ];

      if (!allowedStatuses.contains(
        status.toLowerCase(),
      )) {
        return {
          'success': false,
          'message':
              'Invalid review status',
        };
      }

      final updated =
          await _service.updateReviewStatus(
        id,
        status,
      );

      if (!updated) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review status updated successfully',
        'status': status,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to update review status',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // PUBLISH REVIEW
  // ============================================================

  Future<Map<String, dynamic>>
      publishReview(
    String id,
  ) async {
    try {
      final updated =
          await _service.publishReview(id);

      if (!updated) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review published successfully',
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to publish review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // HIDE REVIEW
  // ============================================================

  Future<Map<String, dynamic>>
      hideReview(
    String id,
  ) async {
    try {
      final updated =
          await _service.hideReview(id);

      if (!updated) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review hidden successfully',
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to hide review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // SET PENDING
  // ============================================================

  Future<Map<String, dynamic>>
      setPending(
    String id,
  ) async {
    try {
      final updated =
          await _service.setPending(id);

      if (!updated) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review marked as pending',
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to update review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // DELETE REVIEW
  // ============================================================

  Future<Map<String, dynamic>>
      deleteReview(
    String id,
  ) async {
    try {
      final deleted =
          await _service.deleteReview(id);

      if (!deleted) {
        return {
          'success': false,
          'message': 'Review not found',
        };
      }

      return {
        'success': true,
        'message':
            'Review deleted successfully',
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to delete review',
        'error': e.toString(),
      };
    }
  }

  // ============================================================
  // SEARCH
  // ============================================================

  Future<Map<String, dynamic>>
      searchReviews(
    String search,
  ) async {
    try {
      final reviews =
          await _service.searchReviews(
        search,
      );

      return {
        'success': true,
        'message':
            'Reviews searched successfully',
        'data': reviews,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to search reviews',
        'error': e.toString(),
        'data':
            <Map<String, dynamic>>[],
      };
    }
  }

  // ============================================================
  // FILTER BY STATUS
  // ============================================================

  Future<Map<String, dynamic>>
      filterByStatus(
    String status,
  ) async {
    try {
      final reviews =
          await _service.getReviewsByStatus(
        status,
      );

      return {
        'success': true,
        'message':
            'Reviews filtered successfully',
        'data': reviews,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to filter reviews',
        'error': e.toString(),
        'data':
            <Map<String, dynamic>>[],
      };
    }
  }

  // ============================================================
  // FILTER BY RATING
  // ============================================================

  Future<Map<String, dynamic>>
      filterByRating(
    double rating,
  ) async {
    try {
      final reviews =
          await _service.getReviewsByRating(
        rating,
      );

      return {
        'success': true,
        'message':
            'Reviews filtered successfully',
        'data': reviews,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to filter reviews',
        'error': e.toString(),
        'data':
            <Map<String, dynamic>>[],
      };
    }
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  Future<Map<String, dynamic>>
      getStatistics() async {
    try {
      final statistics =
          await _service
              .getReviewStatistics();

      return {
        'success': true,
        'message':
            'Review statistics fetched successfully',
        'data': statistics,
      };
    } catch (e) {
      return {
        'success': false,
        'message':
            'Failed to fetch review statistics',
        'error': e.toString(),
        'data': {
          'total': 0,
          'published': 0,
          'pending': 0,
          'hidden': 0,
        },
      };
    }
  }
}