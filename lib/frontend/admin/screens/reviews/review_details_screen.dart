import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_rating_stars.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_status_badge.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewDetailsScreen extends StatelessWidget {
  final ReviewModel review;

  const ReviewDetailsScreen({
    super.key,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    final hasCustomerImage =
        review.customerImage.trim().isNotEmpty;

    final hasProductImage =
        review.productImage.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.textDark,
          ),
        ),
        title: const Text(
          'Review Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 900,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPageHeader(),

                  const SizedBox(height: 24),

                  _buildCustomerCard(
                    hasCustomerImage: hasCustomerImage,
                  ),

                  const SizedBox(height: 18),

                  _buildProductCard(
                    hasProductImage: hasProductImage,
                  ),

                  const SizedBox(height: 18),

                  _buildReviewCard(),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer Review',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'View complete customer feedback and review information',
          style: TextStyle(
            fontSize: 15,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerCard({
    required bool hasCustomerImage,
  }) {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CUSTOMER INFORMATION',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Container(
                width: 70,
                height: 70,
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

              const SizedBox(width: 17),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.customerName,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Review submitted on '
                      '${_formatDate(review.createdAt)}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textGrey,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ReviewStatusBadge(
                      status: review.status,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerIcon() {
    return const Icon(
      Icons.person_rounded,
      size: 36,
      color: AppColors.primary,
    );
  }

  Widget _buildProductCard({
    required bool hasProductImage,
  }) {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PRODUCT INFORMATION',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Container(
                width: 88,
                height: 88,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F3EE),
                  borderRadius:
                      BorderRadius.circular(16),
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

              const SizedBox(width: 18),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.productName,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ReviewRatingStars(
                      rating: review.rating,
                      iconSize: 20,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductIcon() {
    return const Icon(
      Icons.inventory_2_outlined,
      size: 38,
      color: AppColors.primary,
    );
  }

  Widget _buildReviewCard() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CUSTOMER REVIEW',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              const Text(
                'Rating',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),

              const Spacer(),

              ReviewRatingStars(
                rating: review.rating,
                iconSize: 20,
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            width: double.infinity,
            height: 1,
            color: Colors.grey.shade200,
          ),

          const SizedBox(height: 18),

          Text(
            review.review.trim().isEmpty
                ? 'The customer did not add a written review.'
                : review.review,
            style: const TextStyle(
              fontSize: 15,
              height: 1.65,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: child,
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