import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewFilters extends StatefulWidget {
  final TextEditingController? searchController;

  final String? initialSearchText;
  final ReviewStatus? initialSelectedStatus;
  final double? initialSelectedRating;

  final ValueChanged<String>? onSearchChanged;
  final ValueChanged<ReviewStatus?>? onStatusChanged;
  final ValueChanged<double?>? onRatingChanged;

  final VoidCallback? onClear;

  const ReviewFilters({
    super.key,
    this.searchController,
    this.initialSearchText,
    this.initialSelectedStatus,
    this.initialSelectedRating,
    this.onSearchChanged,
    this.onStatusChanged,
    this.onRatingChanged,
    this.onClear,
  });

  @override
  State<ReviewFilters> createState() => _ReviewFiltersState();
}

class _ReviewFiltersState extends State<ReviewFilters> {
  late TextEditingController _searchController;

  String _searchText = '';
  ReviewStatus? _selectedStatus;
  double? _selectedRating;

  @override
  void initState() {
    super.initState();

    _searchText = widget.initialSearchText ?? '';
    _selectedStatus = widget.initialSelectedStatus;
    _selectedRating = widget.initialSelectedRating;

    _searchController =
        widget.searchController ??
        TextEditingController(
          text: _searchText,
        );

    _searchController.addListener(_handleSearchControllerChanged);
  }

  @override
  void didUpdateWidget(covariant ReviewFilters oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.searchController != oldWidget.searchController) {
      _searchController.removeListener(
        _handleSearchControllerChanged,
      );

      if (widget.searchController != null) {
        _searchController =
            widget.searchController!;
      }

      _searchController.addListener(
        _handleSearchControllerChanged,
      );
    }
  }

  void _handleSearchControllerChanged() {
    final value = _searchController.text;

    if (_searchText == value) {
      return;
    }

    setState(() {
      _searchText = value;
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(
      _handleSearchControllerChanged,
    );

    if (widget.searchController == null) {
      _searchController.dispose();
    }

    super.dispose();
  }

  void _handleSearchChanged(String value) {
    setState(() {
      _searchText = value;
    });

    widget.onSearchChanged?.call(value);
  }

  void _handleStatusChanged(ReviewStatus? status) {
    setState(() {
      _selectedStatus = status;
    });

    widget.onStatusChanged?.call(status);
  }

  void _handleRatingChanged(double? rating) {
    setState(() {
      _selectedRating = rating;
    });

    widget.onRatingChanged?.call(rating);
  }

  void _clearFilters() {
    _searchController.clear();

    setState(() {
      _searchText = '';
      _selectedStatus = null;
      _selectedRating = null;
    });

    widget.onSearchChanged?.call('');
    widget.onStatusChanged?.call(null);
    widget.onRatingChanged?.call(null);

    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        if (width < 650) {
          return _buildMobileLayout();
        }

        if (width < 1000) {
          return _buildTabletLayout();
        }

        return _buildDesktopLayout();
      },
    );
  }

  // ------------------------------------------------------------
  // MOBILE
  // ------------------------------------------------------------

  Widget _buildMobileLayout() {
    return _buildContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSearchField(),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildRatingDropdown(),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildStatusDropdown(),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 48,
            child: _buildClearButton(),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // TABLET
  // ------------------------------------------------------------

  Widget _buildTabletLayout() {
    return _buildContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSearchField(),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _buildRatingDropdown(),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _buildStatusDropdown(),
              ),

              const SizedBox(width: 14),

              _buildClearButton(),
            ],
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // DESKTOP
  // ------------------------------------------------------------

  Widget _buildDesktopLayout() {
    return _buildContainer(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: _buildSearchField(),
          ),

          const SizedBox(width: 14),

          Expanded(
            flex: 2,
            child: _buildRatingDropdown(),
          ),

          const SizedBox(width: 14),

          Expanded(
            flex: 2,
            child: _buildStatusDropdown(),
          ),

          const SizedBox(width: 14),

          _buildClearButton(),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // SEARCH
  // ------------------------------------------------------------

  Widget _buildSearchField() {
    return SizedBox(
      height: 50,
      child: TextField(
        controller: _searchController,
        onChanged: _handleSearchChanged,
        textInputAction: TextInputAction.search,
        maxLines: 1,
        decoration: InputDecoration(
          hintText:
              'Search customer, product or review...',

          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 21,
          ),

          suffixIcon: _searchText.isNotEmpty
              ? IconButton(
                  tooltip: 'Clear search',
                  onPressed: () {
                    _searchController.clear();
                    _handleSearchChanged('');
                  },
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 19,
                  ),
                )
              : null,

          filled: true,
          fillColor: const Color(0xFFF9F9FA),

          contentPadding:
              const EdgeInsets.symmetric(
            horizontal: 14,
          ),

          border: _border(),
          enabledBorder: _border(),
          focusedBorder: _focusedBorder(),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // RATING DROPDOWN
  // ------------------------------------------------------------

  Widget _buildRatingDropdown() {
    final String currentValue =
        _selectedRating == null
            ? 'all'
            : _selectedRating!.toInt().toString();

    return SizedBox(
      height: 50,
      child: DropdownButtonFormField<String>(
        initialValue: currentValue,
        isExpanded: true,

        decoration: _filterDecoration(
          icon: Icons.star_outline_rounded,
          hintText: 'All ratings',
        ),

        items: const [
          DropdownMenuItem<String>(
            value: 'all',
            child: Text('All ratings'),
          ),
          DropdownMenuItem<String>(
            value: '5',
            child: Text('5 stars'),
          ),
          DropdownMenuItem<String>(
            value: '4',
            child: Text('4 stars'),
          ),
          DropdownMenuItem<String>(
            value: '3',
            child: Text('3 stars'),
          ),
          DropdownMenuItem<String>(
            value: '2',
            child: Text('2 stars'),
          ),
          DropdownMenuItem<String>(
            value: '1',
            child: Text('1 star'),
          ),
        ],

        onChanged: (value) {
          if (value == null || value == 'all') {
            _handleRatingChanged(null);
            return;
          }

          _handleRatingChanged(
            double.tryParse(value),
          );
        },
      ),
    );
  }

  // ------------------------------------------------------------
  // STATUS DROPDOWN
  // ------------------------------------------------------------

  Widget _buildStatusDropdown() {
    final String currentValue =
        _statusToValue(_selectedStatus);

    return SizedBox(
      height: 50,
      child: DropdownButtonFormField<String>(
        initialValue: currentValue,
        isExpanded: true,

        decoration: _filterDecoration(
          icon: Icons.tune_rounded,
          hintText: 'All status',
        ),

        items: const [
          DropdownMenuItem<String>(
            value: 'all',
            child: Text('All status'),
          ),
          DropdownMenuItem<String>(
            value: 'published',
            child: Text('Published'),
          ),
          DropdownMenuItem<String>(
            value: 'pending',
            child: Text('Pending'),
          ),
          DropdownMenuItem<String>(
            value: 'hidden',
            child: Text('Hidden'),
          ),
        ],

        onChanged: (value) {
          _handleStatusChanged(
            _valueToStatus(value),
          );
        },
      ),
    );
  }

  // ------------------------------------------------------------
  // STATUS HELPERS
  // ------------------------------------------------------------

  String _statusToValue(
    ReviewStatus? status,
  ) {
    if (status == null) {
      return 'all';
    }

    switch (status) {
      case ReviewStatus.published:
        return 'published';

      case ReviewStatus.pending:
        return 'pending';

      case ReviewStatus.hidden:
        return 'hidden';
    }
  }

  ReviewStatus? _valueToStatus(
    String? value,
  ) {
    switch (value) {
      case 'published':
        return ReviewStatus.published;

      case 'pending':
        return ReviewStatus.pending;

      case 'hidden':
        return ReviewStatus.hidden;

      default:
        return null;
    }
  }

  // ------------------------------------------------------------
  // CLEAR BUTTON
  // ------------------------------------------------------------

  Widget _buildClearButton() {
    return SizedBox(
      height: 50,
      child: OutlinedButton.icon(
        onPressed: _clearFilters,

        icon: const Icon(
          Icons.refresh_rounded,
          size: 19,
        ),

        label: const Text(
          'Clear',
        ),

        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,

          padding:
              const EdgeInsets.symmetric(
            horizontal: 18,
          ),

          side: BorderSide(
            color: Colors.grey.shade300,
          ),

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(13),
          ),

          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // CONTAINER
  // ------------------------------------------------------------

  Widget _buildContainer({
    required EdgeInsetsGeometry padding,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: _containerDecoration(),
      child: child,
    );
  }

  BoxDecoration _containerDecoration() {
    return BoxDecoration(
      color: Colors.white,

      borderRadius:
          BorderRadius.circular(18),

      border: Border.all(
        color: Colors.grey.shade200,
      ),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.025),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  // ------------------------------------------------------------
  // DECORATION
  // ------------------------------------------------------------

  InputDecoration _filterDecoration({
    required IconData icon,
    required String hintText,
  }) {
    return InputDecoration(
      hintText: hintText,

      prefixIcon: Icon(
        icon,
        size: 20,
      ),

      filled: true,

      fillColor:
          const Color(0xFFF9F9FA),

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 12,
      ),

      border: _border(),
      enabledBorder: _border(),
      focusedBorder: _focusedBorder(),
    );
  }

  OutlineInputBorder _border() {
    return OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(13),

      borderSide: BorderSide(
        color: Colors.grey.shade200,
      ),
    );
  }

  OutlineInputBorder _focusedBorder() {
    return OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(13),

      borderSide: const BorderSide(
        color: AppColors.primary,
        width: 1.4,
      ),
    );
  }
}