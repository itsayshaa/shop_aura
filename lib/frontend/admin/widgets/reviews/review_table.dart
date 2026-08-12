import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_action_buttons.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_rating_stars.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_status_badge.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewTable extends StatefulWidget {
  final List<ReviewModel> reviews;

  final ValueChanged<ReviewModel> onView;
  final ValueChanged<ReviewModel> onStatusChange;
  final ValueChanged<ReviewModel> onDelete;

  const ReviewTable({
    super.key,
    required this.reviews,
    required this.onView,
    required this.onStatusChange,
    required this.onDelete,
  });

  @override
  State<ReviewTable> createState() => _ReviewTableState();
}

class _ReviewTableState extends State<ReviewTable> {
  late List<ReviewModel> _reviews;

  String? _processingReviewId;

  @override
  void initState() {
    super.initState();

    _reviews = List<ReviewModel>.from(widget.reviews);
  }

  @override
  void didUpdateWidget(
    covariant ReviewTable oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.reviews != widget.reviews) {
      _reviews = List<ReviewModel>.from(widget.reviews);
    }
  }

  Future<void> _handleStatusChange(
    ReviewModel review,
  ) async {
    if (_processingReviewId != null) {
      return;
    }

    setState(() {
      _processingReviewId = review.id;
    });

    try {
      widget.onStatusChange(review);

      await Future<void>.delayed(
        const Duration(milliseconds: 250),
      );
    } finally {
      if (mounted) {
        setState(() {
          _processingReviewId = null;
        });
      }
    }
  }

  void _handleDelete(ReviewModel review) {
    widget.onDelete(review);
  }

  @override
  Widget build(BuildContext context) {
    if (_reviews.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 1250,
            ),
            child: Column(
              children: [
                _buildTableHeader(),

                ..._reviews.map(
                  (review) => _buildReviewRow(review),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      color: const Color(0xFFF9F9FA),
      child: const Row(
        children: [
          Expanded(
            flex: 3,
            child: _TableHeaderText(
              text: 'CUSTOMER',
            ),
          ),

          Expanded(
            flex: 3,
            child: _TableHeaderText(
              text: 'PRODUCT',
            ),
          ),

          Expanded(
            flex: 2,
            child: _TableHeaderText(
              text: 'RATING',
            ),
          ),

          Expanded(
            flex: 4,
            child: _TableHeaderText(
              text: 'REVIEW',
            ),
          ),

          Expanded(
            flex: 2,
            child: _TableHeaderText(
              text: 'DATE',
            ),
          ),

          Expanded(
            flex: 2,
            child: _TableHeaderText(
              text: 'STATUS',
            ),
          ),

          SizedBox(
            width: 145,
            child: _TableHeaderText(
              text: 'ACTIONS',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewRow(
    ReviewModel review,
  ) {
    final isProcessing =
        _processingReviewId == review.id;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isProcessing ? 0.55 : 1,
      child: Container(
        height: 105,
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
        ),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: _buildCustomerInfo(review),
            ),

            Expanded(
              flex: 3,
              child: _buildProductInfo(review),
            ),

            Expanded(
              flex: 2,
              child: ReviewRatingStars(
                rating: review.rating,
                iconSize: 16,
              ),
            ),

            Expanded(
              flex: 4,
              child: Text(
                review.review.trim().isEmpty
                    ? 'No review message'
                    : review.review,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: AppColors.textGrey,
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: Text(
                _formatDate(review.createdAt),
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textGrey,
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: ReviewStatusBadge(
                status: review.status,
              ),
            ),

            SizedBox(
              width: 145,
              child: Center(
                child: isProcessing
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : ReviewActionButtons(
                        status: review.status,
                        onView: () {
                          widget.onView(review);
                        },
                        onStatusChange: () {
                          _handleStatusChange(review);
                        },
                        onDelete: () {
                          _handleDelete(review);
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerInfo(
    ReviewModel review,
  ) {
    final hasCustomerImage =
        review.customerImage.trim().isNotEmpty;

    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            shape: BoxShape.circle,
          ),
          child: hasCustomerImage
              ? Image.network(
                  review.customerImage,
                  fit: BoxFit.cover,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return _buildCustomerIcon();
                  },
                )
              : _buildCustomerIcon(),
        ),

        const SizedBox(width: 13),

        Expanded(
          child: Text(
            review.customerName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerIcon() {
    return const Icon(
      Icons.person_rounded,
      size: 27,
      color: AppColors.primary,
    );
  }

  Widget _buildProductInfo(
    ReviewModel review,
  ) {
    final hasProductImage =
        review.productImage.trim().isNotEmpty;

    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFF7F3EE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: hasProductImage
              ? Image.network(
                  review.productImage,
                  fit: BoxFit.cover,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return _buildProductIcon();
                  },
                )
              : _buildProductIcon(),
        ),

        const SizedBox(width: 13),

        Expanded(
          child: Text(
            review.productName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              height: 1.35,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductIcon() {
    return const Icon(
      Icons.inventory_2_outlined,
      size: 27,
      color: AppColors.primary,
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.rate_review_outlined,
            size: 58,
            color: AppColors.textGrey,
          ),

          SizedBox(height: 16),

          Text(
            'No reviews found',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),

          SizedBox(height: 7),

          Text(
            'Try changing your search or filters.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} '
        '${months[date.month - 1]} '
        '${date.year}';
  }
}

class _TableHeaderText extends StatelessWidget {
  final String text;
  final TextAlign textAlign;

  const _TableHeaderText({
    required this.text,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        color: AppColors.textGrey,
        letterSpacing: 0.7,
      ),
    );
  }
}