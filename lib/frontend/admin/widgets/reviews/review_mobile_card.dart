import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_action_buttons.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_rating_stars.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_status_badge.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewMobileCard extends StatelessWidget {
  final ReviewModel review;
  final VoidCallback onView;
  final VoidCallback onStatusChange;
  final VoidCallback onDelete;

  const ReviewMobileCard({
    super.key,
    required this.review,
    required this.onView,
    required this.onStatusChange,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hasCustomerImage = review.customerImage.trim().isNotEmpty;
    final hasProductImage = review.productImage.trim().isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Customer information and status
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCustomerAvatar(
                hasCustomerImage: hasCustomerImage,
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      _formatDate(review.createdAt),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGrey,
                      ),
                    ),

                    const SizedBox(height: 9),

                    ReviewRatingStars(
                      rating: review.rating,
                      iconSize: 17,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              ReviewStatusBadge(
                status: review.status,
              ),
            ],
          ),

          const SizedBox(height: 18),

          _buildDivider(),

          const SizedBox(height: 16),

          // Product information
          const Text(
            'PRODUCT',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              _buildProductImage(
                hasProductImage: hasProductImage,
              ),

              const SizedBox(width: 12),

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
          ),

          const SizedBox(height: 17),

          _buildDivider(),

          const SizedBox(height: 16),

          // Review text
          const Text(
            'CUSTOMER REVIEW',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            review.review.trim().isEmpty
                ? 'No review message was added.'
                : review.review,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 18),

          _buildDivider(),

          const SizedBox(height: 14),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ReviewActionButtons(
                status: review.status,
                onView: onView,
                onStatusChange: onStatusChange,
                onDelete: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerAvatar({
    required bool hasCustomerImage,
  }) {
    return Container(
      width: 54,
      height: 54,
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
    );
  }

  Widget _buildCustomerIcon() {
    return const Icon(
      Icons.person_rounded,
      size: 29,
      color: AppColors.primary,
    );
  }

  Widget _buildProductImage({
    required bool hasProductImage,
  }) {
    return Container(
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
    );
  }

  Widget _buildProductIcon() {
    return const Icon(
      Icons.inventory_2_outlined,
      size: 27,
      color: AppColors.primary,
    );
  }

  Widget _buildDivider() {
    return Container(
      width: double.infinity,
      height: 1,
      color: Colors.grey.shade200,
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

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}