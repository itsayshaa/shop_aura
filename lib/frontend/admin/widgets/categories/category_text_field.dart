import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData? prefixIcon;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool readOnly;

  const CategoryTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.prefixIcon,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.readOnly = false,
  });

  @override
  State<CategoryTextField> createState() => _CategoryTextFieldState();
}

class _CategoryTextFieldState extends State<CategoryTextField> {
  bool _hasText = false;
  bool _isFocused = false;

  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();

    _hasText = widget.controller.text.trim().isNotEmpty;

    widget.controller.addListener(_handleControllerChange);
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleControllerChange() {
    final hasText = widget.controller.text.trim().isNotEmpty;

    if (_hasText != hasText && mounted) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  @override
  void didUpdateWidget(covariant CategoryTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleControllerChange);

      widget.controller.addListener(_handleControllerChange);

      _hasText = widget.controller.text.trim().isNotEmpty;
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleControllerChange);

    _focusNode.removeListener(_handleFocusChange);

    _focusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMultiline = widget.maxLines > 1;

    final Color iconColor = _isFocused ? AppColors.primary : AppColors.textGrey;

    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      maxLines: widget.maxLines,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      readOnly: widget.readOnly,

      onChanged: (value) {
        if (widget.onChanged != null) {
          widget.onChanged!(value);
        }
      },

      style: const TextStyle(fontSize: 14, color: AppColors.textDark),

      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        alignLabelWithHint: isMultiline,

        labelStyle: TextStyle(
          fontSize: 14,
          color: _isFocused ? AppColors.primary : AppColors.textGrey,
        ),

        hintStyle: const TextStyle(fontSize: 14, color: AppColors.textGrey),

        prefixIcon: widget.prefixIcon == null
            ? null
            : Padding(
                padding: EdgeInsets.only(bottom: isMultiline ? 70 : 0),
                child: Icon(widget.prefixIcon, color: iconColor),
              ),

        suffixIcon: _hasText && !widget.readOnly
            ? IconButton(
                tooltip: 'Clear',
                icon: const Icon(
                  Icons.close_rounded,
                  size: 19,
                  color: AppColors.textGrey,
                ),
                onPressed: () {
                  widget.controller.clear();

                  if (widget.onChanged != null) {
                    widget.onChanged!('');
                  }
                },
              )
            : null,

        filled: true,

        fillColor: widget.readOnly
            ? const Color(0xFFF3F3F4)
            : const Color(0xFFFAFAFB),

        contentPadding: EdgeInsets.symmetric(
          horizontal: widget.prefixIcon == null ? 16 : 12,
          vertical: isMultiline ? 16 : 18,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}
