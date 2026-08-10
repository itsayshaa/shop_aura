import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/admin/screens/reviews/review_details_screen.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_mobile_card.dart';
import 'package:shop_aura/frontend/admin/widgets/reviews/review_table.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _searchText = '';

  ReviewStatus? _selectedStatus;

  final List<ReviewModel> _reviews = [
    ReviewModel(
      id: 'review_1',
      customerName: 'Aisha Rahman',
      customerImage: '',
      productId: 'product_1',
      productName: 'Apple iPhone 16 Pro',
      productImage: '',
      rating: 5.0,
      review:
          'Excellent phone with a beautiful display and amazing camera quality. The performance is very smooth.',
      createdAt: DateTime(2026, 7, 28),
      status: ReviewStatus.published,
    ),

    ReviewModel(
      id: 'review_2',
      customerName: 'Muhammed Ali',
      customerImage: '',
      productId: 'product_2',
      productName: 'Samsung Galaxy S25',
      productImage: '',
      rating: 4.0,
      review:
          'The phone is good and the battery lasts for a long time. The display quality is also excellent.',
      createdAt: DateTime(2026, 7, 27),
      status: ReviewStatus.published,
    ),

    ReviewModel(
      id: 'review_3',
      customerName: 'Fathima N',
      customerImage: '',
      productId: 'product_3',
      productName: 'Nike Air Max Shoes',
      productImage: '',
      rating: 5.0,
      review:
          'Very comfortable shoes. The quality is good and the size is perfect.',
      createdAt: DateTime(2026, 7, 25),
      status: ReviewStatus.pending,
    ),

    ReviewModel(
      id: 'review_4',
      customerName: 'Nihal K',
      customerImage: '',
      productId: 'product_4',
      productName: 'Sony Wireless Headphones',
      productImage: '',
      rating: 3.0,
      review:
          'Sound quality is good, but I expected better battery backup for this price.',
      createdAt: DateTime(2026, 7, 23),
      status: ReviewStatus.hidden,
    ),

    ReviewModel(
      id: 'review_5',
      customerName: 'Sara Joseph',
      customerImage: '',
      productId: 'product_5',
      productName: 'Dell Inspiron Laptop',
      productImage: '',
      rating: 4.5,
      review:
          'The laptop is fast and suitable for work and studies. The build quality is nice.',
      createdAt: DateTime(2026, 7, 21),
      status: ReviewStatus.published,
    ),

    ReviewModel(
      id: 'review_6',
      customerName: 'Arjun S',
      customerImage: '',
      productId: 'product_6',
      productName: 'Apple Watch Series 10',
      productImage: '',
      rating: 4.0,
      review:
          'The watch has useful health features and a premium design. Overall, a good product.',
      createdAt: DateTime(2026, 7, 19),
      status: ReviewStatus.pending,
    ),
  ];

  List<ReviewModel> get _filteredReviews {
    final query = _searchText.trim().toLowerCase();

    return _reviews.where((review) {
      final matchesSearch =
          query.isEmpty ||
          review.customerName.toLowerCase().contains(query) ||
          review.productName.toLowerCase().contains(query) ||
          review.review.toLowerCase().contains(query);

      final matchesStatus =
          _selectedStatus == null ||
          review.status == _selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  int get _publishedCount {
    return _reviews
        .where(
          (review) =>
              review.status == ReviewStatus.published,
        )
        .length;
  }

  int get _pendingCount {
    return _reviews
        .where(
          (review) =>
              review.status == ReviewStatus.pending,
        )
        .length;
  }

  int get _hiddenCount {
    return _reviews
        .where(
          (review) =>
              review.status == ReviewStatus.hidden,
        )
        .length;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openReviewDetails(ReviewModel review) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          return ReviewDetailsScreen(
            review: review,
          );
        },
      ),
    );
  }

  void _changeReviewStatus(ReviewModel review) {
    final isPublished =
        review.status == ReviewStatus.published;

    final newStatus = isPublished
        ? ReviewStatus.hidden
        : ReviewStatus.published;

    setState(() {
      final index = _reviews.indexWhere(
        (item) => item.id == review.id,
      );

      if (index != -1) {
        _reviews[index] = review.copyWith(
          status: newStatus,
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isPublished
              ? '${review.customerName}\'s review was hidden'
              : '${review.customerName}\'s review was published',
        ),
      ),
    );
  }

  void _deleteReview(ReviewModel review) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Delete Review',
          ),
          content: Text(
            'Are you sure you want to delete the review from '
            '${review.customerName}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Cancel',
              ),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  _reviews.removeWhere(
                    (item) => item.id == review.id,
                  );
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Review deleted successfully',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final reviews = _filteredReviews;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            const SizedBox(height: 24),

            _buildStatistics(),

            const SizedBox(height: 28),

            _buildFilters(),

            const SizedBox(height: 22),

            LayoutBuilder(
              builder: (
                context,
                constraints,
              ) {
                final isMobile =
                    constraints.maxWidth < 850;

                if (reviews.isEmpty) {
                  return _buildEmptyState();
                }

                if (isMobile) {
                  return Column(
                    children: reviews.map(
                      (review) {
                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 14,
                          ),
                          child: ReviewMobileCard(
                            review: review,
                            onView: () {
                              _openReviewDetails(
                                review,
                              );
                            },
                            onStatusChange: () {
                              _changeReviewStatus(
                                review,
                              );
                            },
                            onDelete: () {
                              _deleteReview(
                                review,
                              );
                            },
                          ),
                        );
                      },
                    ).toList(),
                  );
                }

                return ReviewTable(
                  reviews: reviews,
                  onView: _openReviewDetails,
                  onStatusChange:
                      _changeReviewStatus,
                  onDelete: _deleteReview,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          'Reviews',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),

        SizedBox(height: 6),

        Text(
          'Manage customer product reviews',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildStatistics() {
    return LayoutBuilder(
      builder: (
        context,
        constraints,
      ) {
        final isMobile =
            constraints.maxWidth < 650;

        final cards = [
          _buildStatCard(
            title: 'Total Reviews',
            value: _reviews.length.toString(),
            icon: Icons.reviews_outlined,
          ),

          _buildStatCard(
            title: 'Published',
            value: _publishedCount.toString(),
            icon:
                Icons.check_circle_outline_rounded,
          ),

          _buildStatCard(
            title: 'Pending',
            value: _pendingCount.toString(),
            icon:
                Icons.hourglass_empty_rounded,
          ),

          _buildStatCard(
            title: 'Hidden',
            value: _hiddenCount.toString(),
            icon:
                Icons.visibility_off_outlined,
          ),
        ];

        if (isMobile) {
          return GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.45,
            children: cards,
          );
        }

        return Row(
          children: cards
              .map(
                (card) => Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(
                      right: 14,
                    ),
                    child: card,
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary
                  .withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.w800,
                    color:
                        AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  title,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color:
                        AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return LayoutBuilder(
      builder: (
        context,
        constraints,
      ) {
        final isMobile =
            constraints.maxWidth < 700;

        final searchField =
            _buildSearchField();

        final statusFilter =
            _buildStatusFilter();

        if (isMobile) {
          return Column(
            children: [
              searchField,

              const SizedBox(height: 14),

              statusFilter,
            ],
          );
        }

        return Row(
          children: [
            SizedBox(
              width: 380,
              child: searchField,
            ),

            const SizedBox(width: 16),

            SizedBox(
              width: 210,
              child: statusFilter,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() {
          _searchText = value;
        });
      },
      decoration: InputDecoration(
        hintText:
            'Search customer, product or review...',
        prefixIcon: const Icon(
          Icons.search_rounded,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.4,
          ),
        ),
      ),
    );
  }

  Widget _buildStatusFilter() {
    return DropdownButtonFormField<
        ReviewStatus?>(
      value: _selectedStatus,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.4,
          ),
        ),
      ),
      hint: const Text(
        'All Status',
      ),
      items: [
        const DropdownMenuItem<
            ReviewStatus?>(
          value: null,
          child: Text(
            'All Status',
          ),
        ),

        ...ReviewStatus.values.map(
          (status) {
            return DropdownMenuItem<
                ReviewStatus?>(
              value: status,
              child: Text(
                status.label,
              ),
            );
          },
        ),
      ],
      onChanged: (value) {
        setState(() {
          _selectedStatus = value;
        });
      },
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.symmetric(
        vertical: 70,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.rate_review_outlined,
            size: 55,
            color: AppColors.textGrey,
          ),

          SizedBox(height: 15),

          Text(
            'No reviews found',
            style: TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.w700,
              color:
                  AppColors.textDark,
            ),
          ),

          SizedBox(height: 6),

          Text(
            'Try changing the search or status filter.',
            textAlign:
                TextAlign.center,
            style: TextStyle(
              color:
                  AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}