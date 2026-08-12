import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryActionButtons extends StatefulWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CategoryActionButtons({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<CategoryActionButtons> createState() =>
      _CategoryActionButtonsState();
}

class _CategoryActionButtonsState
    extends State<CategoryActionButtons> {
  bool _isEditing = false;
  bool _isDeleting = false;

  Future<void> _handleEdit() async {
    if (_isEditing || _isDeleting) return;

    setState(() {
      _isEditing = true;
    });

    try {
      widget.onEdit();

      await Future.delayed(
        const Duration(milliseconds: 400),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isEditing = false;
        });
      }
    }
  }

  Future<void> _handleDelete() async {
    if (_isEditing || _isDeleting) return;

    setState(() {
      _isDeleting = true;
    });

    try {
      widget.onDelete();

      await Future.delayed(
        const Duration(milliseconds: 500),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isBusy = _isEditing || _isDeleting;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Tooltip(
          message: 'Edit Category',
          child: _actionButton(
            icon: Icons.edit_outlined,
            iconColor: AppColors.primary,
            backgroundColor:
                AppColors.primary.withOpacity(0.08),
            onPressed: isBusy ? null : _handleEdit,
            isLoading: _isEditing,
          ),
        ),

        const SizedBox(width: 8),

        Tooltip(
          message: 'Delete Category',
          child: _actionButton(
            icon: Icons.delete_outline_rounded,
            iconColor: Colors.red,
            backgroundColor:
                Colors.red.withOpacity(0.07),
            onPressed: isBusy ? null : _handleDelete,
            isLoading: _isDeleting,
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required VoidCallback? onPressed,
    required bool isLoading,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: onPressed == null ? 0.55 : 1.0,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(
                          iconColor,
                        ),
                      ),
                    )
                  : Icon(
                      icon,
                      size: 20,
                      color: iconColor,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}