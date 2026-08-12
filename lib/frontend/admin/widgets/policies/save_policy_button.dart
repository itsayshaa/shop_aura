import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class SavePolicyButton extends StatefulWidget {
  final VoidCallback onPressed;

  final String buttonText;
  final String loadingText;

  const SavePolicyButton({
    super.key,
    required this.onPressed,
    this.buttonText = 'Save Changes',
    this.loadingText = 'Saving...',
  });

  @override
  State<SavePolicyButton> createState() =>
      _SavePolicyButtonState();
}

class _SavePolicyButtonState
    extends State<SavePolicyButton> {
  bool _isLoading = false;

  Future<void> _handlePressed() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      widget.onPressed();

      // Small delay to show the loading state.
      await Future<void>.delayed(
        const Duration(milliseconds: 500),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: _isLoading
            ? null
            : _handlePressed,

        icon: _isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(
                Icons.save_outlined,
                size: 20,
              ),

        label: Text(
          _isLoading
              ? widget.loadingText
              : widget.buttonText,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor:
              AppColors.primary.withOpacity(0.6),
          disabledForegroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 14,
          ),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}