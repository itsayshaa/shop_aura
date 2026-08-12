import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryDropdownField extends StatefulWidget {
  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final IconData? prefixIcon;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const CategoryDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.prefixIcon,
    this.validator,
  });

  @override
  State<CategoryDropdownField> createState() =>
      _CategoryDropdownFieldState();
}

class _CategoryDropdownFieldState
    extends State<CategoryDropdownField> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = _getValidValue(widget.value);
  }

  @override
  void didUpdateWidget(
    covariant CategoryDropdownField oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    // Update internal value when the parent changes the value.
    if (oldWidget.value != widget.value ||
        oldWidget.items != widget.items) {
      final newValue = _getValidValue(widget.value);

      if (newValue != _selectedValue) {
        setState(() {
          _selectedValue = newValue;
        });
      }
    }
  }

  String? _getValidValue(String? value) {
    if (value == null) {
      return null;
    }

    if (widget.items.contains(value)) {
      return value;
    }

    return null;
  }

  void _handleChanged(String? value) {
    setState(() {
      _selectedValue = value;
    });

    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _getValidValue(_selectedValue),
      isExpanded: true,
      validator: widget.validator,
      onChanged: _handleChanged,

      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.textGrey,
      ),

      style: const TextStyle(
        fontSize: 14,
        color: AppColors.textDark,
      ),

      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,

        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(
                widget.prefixIcon,
                color: AppColors.textGrey,
              ),

        filled: true,
        fillColor: const Color(0xFFFAFAFB),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),

        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),

        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),

        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Colors.red,
            width: 1.5,
          ),
        ),
      ),

      items: widget.items.map(
        (item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ).toList(),
    );
  }
}