import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_action_buttons.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_rating_stars.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_status_badge.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewMobileCard extends StatefulWidget {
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
  State<ReviewMobileCard> createState() =>
      _ReviewMobileCardState();
}

class _ReviewMobileCardState
    extends State<ReviewMobileCard> {
  bool _isChangingStatus = false;
  bool _isDeleting = false;
  bool _isReviewExpanded = false;

  bool _customerImageError = false;
  bool _productImageError = false;

  ReviewModel get review => widget.review;

  bool get _hasCustomerImage =>
      review.customerImage.trim().isNotEmpty &&
      !_customerImageError;

  bool get _hasProductImage =>
      review.productImage.trim().isNotEmpty &&
      !_productImageError;

  // ------------------------------------------------------------
  // VIEW REVIEW
  // ------------------------------------------------------------

  void _handleView() {
    if (_isDeleting || _isChangingStatus) {
      return;
    }

    widget.onView();
  }

  // ------------------------------------------------------------
  // CHANGE STATUS
  // ------------------------------------------------------------

  Future<void> _handleStatusChange() async {
    if (_isChangingStatus || _isDeleting) {
      return;
    }

    setState(() {
      _isChangingStatus = true;
    });

    try {
      widget.onStatusChange();

      // Small delay gives the button a proper loading state.
      await Future.delayed(
        const Duration(milliseconds: 300),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isChangingStatus = false;
        });
      }
    }
  }

  // ------------------------------------------------------------
  // DELETE
  // ------------------------------------------------------------

  Future<void> _handleDelete() async {
    if (_isDeleting || _isChangingStatus) {
      return;
    }

    setState(() {
      _isDeleting = true;
    });

    try {
      widget.onDelete();

      await Future.delayed(
        const Duration(milliseconds: 300),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  // ------------------------------------------------------------
  // REVIEW EXPAND
  // ------------------------------------------------------------

  void _toggleReview() {
    setState(() {
      _isReviewExpanded = !_isReviewExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: _isDeleting ? 0.55 : 1.0,
      child: Container(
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
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // CUSTOMER INFORMATION
            // --------------------------------------------------

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _buildCustomerAvatar(),

                const SizedBox(width: 13),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.customerName,
                        maxLines: 1,
                        overflow:
                            TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight:
                              FontWeight.w700,
                          color:
                              AppColors.textDark,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        _formatDate(
                          review.createdAt,
                        ),
                        style: const TextStyle(
                          fontSize: 12,
                          color:
                              AppColors.textGrey,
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

            // --------------------------------------------------
            // PRODUCT
            // --------------------------------------------------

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
                _buildProductImage(),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    review.productName,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.35,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 17),

            _buildDivider(),

            const SizedBox(height: 16),

            // --------------------------------------------------
            // REVIEW
            // --------------------------------------------------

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

            _buildReviewText(),

            const SizedBox(height: 18),

            _buildDivider(),

            const SizedBox(height: 14),

            // --------------------------------------------------
            // ACTIONS
            // --------------------------------------------------

            _buildActions(),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // CUSTOMER AVATAR
  // ------------------------------------------------------------

  Widget _buildCustomerAvatar() {
    return Container(
      width: 54,
      height: 54,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color:
            AppColors.primary.withOpacity(0.08),
        shape: BoxShape.circle,
      ),
      child: _hasCustomerImage
          ? Image.network(
              review.customerImage,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                WidgetsBinding.instance
                    .addPostFrameCallback((_) {
                  if (mounted &&
                      !_customerImageError) {
                    setState(() {
                      _customerImageError =
                          true;
                    });
                  }
                });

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

  // ------------------------------------------------------------
  // PRODUCT IMAGE
  // ------------------------------------------------------------

  Widget _buildProductImage() {
    return Container(
      width: 58,
      height: 58,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F3EE),
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: _hasProductImage
          ? Image.network(
              review.productImage,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                WidgetsBinding.instance
                    .addPostFrameCallback((_) {
                  if (mounted &&
                      !_productImageError) {
                    setState(() {
                      _productImageError =
                          true;
                    });
                  }
                });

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

  // ------------------------------------------------------------
  // REVIEW TEXT
  // ------------------------------------------------------------

  Widget _buildReviewText() {
    final reviewText = review.review.trim();

    if (reviewText.isEmpty) {
      return const Text(
        'No review message was added.',
        style: TextStyle(
          fontSize: 13,
          height: 1.5,
          color: AppColors.textGrey,
        ),
      );
    }

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        AnimatedSize(
          duration:
              const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: Text(
            reviewText,
            maxLines:
                _isReviewExpanded ? null : 4,
            overflow: _isReviewExpanded
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textGrey,
            ),
          ),
        ),

        if (reviewText.length > 150) ...[
          const SizedBox(height: 7),

          InkWell(
            onTap: _toggleReview,
            borderRadius:
                BorderRadius.circular(6),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                vertical: 3,
                horizontal: 2,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _isReviewExpanded
                        ? 'Show less'
                        : 'Read more',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: 3),

                  Icon(
                    _isReviewExpanded
                        ? Icons
                            .keyboard_arrow_up_rounded
                        : Icons
                            .keyboard_arrow_down_rounded,
                    size: 18,
                    color:
                        AppColors.primary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ------------------------------------------------------------
  // ACTIONS
  // ------------------------------------------------------------

  Widget _buildActions() {
    if (_isDeleting) {
      return const SizedBox(
        height: 38,
        child: Center(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.end,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2,
                  color:
                      AppColors.primary,
                ),
              ),

              SizedBox(width: 9),

              Text(
                'Deleting...',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight:
                      FontWeight.w600,
                  color:
                      AppColors.textGrey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_isChangingStatus) {
      return const SizedBox(
        height: 38,
        child: Center(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.end,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2,
                  color:
                      AppColors.primary,
                ),
              ),

              SizedBox(width: 9),

              Text(
                'Updating...',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight:
                      FontWeight.w600,
                  color:
                      AppColors.textGrey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment:
          MainAxisAlignment.end,
      children: [
        ReviewActionButtons(
          status: review.status,
          onView: _handleView,
          onStatusChange:
              _handleStatusChange,
          onDelete: _handleDelete,
        ),
      ],
    );
  }

  // ------------------------------------------------------------
  // DIVIDER
  // ------------------------------------------------------------

  Widget _buildDivider() {
    return Container(
      width: double.infinity,
      height: 1,
      color: Colors.grey.shade200,
    );
  }

  // ------------------------------------------------------------
  // DATE
  // ------------------------------------------------------------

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