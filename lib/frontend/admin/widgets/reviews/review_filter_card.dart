import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewFilterCard extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;

  final double? selectedRating;
  final ValueChanged<double?> onRatingChanged;

  final ReviewStatus? selectedStatus;
  final ValueChanged<ReviewStatus?> onStatusChanged;

  final VoidCallback onClear;

  const ReviewFilterCard({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.selectedRating,
    required this.onRatingChanged,
    required this.selectedStatus,
    required this.onStatusChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 750;

          if (isMobile) {
            return Column(
              children: [
                _buildSearchField(),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: _buildRatingFilter(),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: _buildStatusFilter(),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: _buildClearButton(),
                ),
              ],
            );
          }

          return Row(
            children: [
              Expanded(
                flex: 4,
                child: _buildSearchField(),
              ),

              const SizedBox(width: 14),

              Expanded(
                flex: 2,
                child: _buildRatingFilter(),
              ),

              const SizedBox(width: 14),

              Expanded(
                flex: 2,
                child: _buildStatusFilter(),
              ),

              const SizedBox(width: 14),

              _buildClearButton(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return SizedBox(
      height: 50,
      child: TextField(
        controller: searchController,
        onChanged: onSearchChanged,
        decoration: InputDecoration(
          hintText: 'Search customer, product or review...',
          prefixIcon: const Icon(
            Icons.search_rounded,
          ),
          filled: true,
          fillColor: const Color(0xFFF9F9FA),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(
              color: AppColors.primary,
              width: 1.4,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRatingFilter() {
    return SizedBox(
      height: 50,
      child: DropdownButtonFormField<double?>(
        value: selectedRating,
        isExpanded: true,
        decoration: _filterDecoration(
          icon: Icons.star_outline_rounded,
          hintText: 'All ratings',
        ),
        items: const [
          DropdownMenuItem<double?>(
            value: null,
            child: Text('All ratings'),
          ),

          DropdownMenuItem<double?>(
            value: 5,
            child: Text('5 stars'),
          ),

          DropdownMenuItem<double?>(
            value: 4,
            child: Text('4 stars'),
          ),

          DropdownMenuItem<double?>(
            value: 3,
            child: Text('3 stars'),
          ),

          DropdownMenuItem<double?>(
            value: 2,
            child: Text('2 stars'),
          ),

          DropdownMenuItem<double?>(
            value: 1,
            child: Text('1 star'),
          ),
        ],
        onChanged: onRatingChanged,
      ),
    );
  }

  Widget _buildStatusFilter() {
    return SizedBox(
      height: 50,
      child: DropdownButtonFormField<ReviewStatus?>(
        value: selectedStatus,
        isExpanded: true,
        decoration: _filterDecoration(
          icon: Icons.tune_rounded,
          hintText: 'All status',
        ),
        items: const [
          DropdownMenuItem<ReviewStatus?>(
            value: null,
            child: Text('All status'),
          ),

          DropdownMenuItem<ReviewStatus?>(
            value: ReviewStatus.published,
            child: Text('Published'),
          ),

          DropdownMenuItem<ReviewStatus?>(
            value: ReviewStatus.pending,
            child: Text('Pending'),
          ),

          DropdownMenuItem<ReviewStatus?>(
            value: ReviewStatus.hidden,
            child: Text('Hidden'),
          ),
        ],
        onChanged: onStatusChanged,
      ),
    );
  }

  InputDecoration _filterDecoration({
    required IconData icon,
    required String hintText,
  }) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xFFF9F9FA),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.4,
        ),
      ),
    );
  }

  Widget _buildClearButton() {
    return SizedBox(
      height: 50,
      child: OutlinedButton.icon(
        onPressed: onClear,
        icon: const Icon(
          Icons.refresh_rounded,
          size: 19,
        ),
        label: const Text(
          'Clear',
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
          ),
          side: BorderSide(
            color: Colors.grey.shade300,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}