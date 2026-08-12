import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategorySearchField extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;
  final double width;
  final bool showClearButton;

  const CategorySearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = 'Search category...',
    this.width = 560,
    this.showClearButton = true,
  });

  @override
  State<CategorySearchField> createState() =>
      _CategorySearchFieldState();
}

class _CategorySearchFieldState
    extends State<CategorySearchField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
        widget.controller ?? TextEditingController();

    _controller.addListener(_updateUI);
  }

  @override
  void dispose() {
    _controller.removeListener(_updateUI);

    if (widget.controller == null) {
      _controller.dispose();
    }

    super.dispose();
  }

  void _updateUI() {
    setState(() {});
  }

  void _clearSearch() {
    _controller.clear();

    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: TextField(
        controller: _controller,
        onChanged: widget.onChanged,
        style: const TextStyle(
          fontSize: 15,
          color: AppColors.textDark,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,

          hintStyle: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 15,
          ),

          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.textDark,
            size: 23,
          ),

          suffixIcon:
              widget.showClearButton &&
                      _controller.text.isNotEmpty
                  ? IconButton(
                      onPressed: _clearSearch,
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: AppColors.textGrey,
                      ),
                    )
                  : null,

          filled: true,
          fillColor: Colors.white,

          contentPadding:
              const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 17,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primary,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}