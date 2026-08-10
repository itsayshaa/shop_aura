import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';

class ReviewActionButtons extends StatelessWidget {
  final ReviewStatus status;
  final VoidCallback onView;
  final VoidCallback onStatusChange;
  final VoidCallback onDelete;

  const ReviewActionButtons({
    super.key,
    required this.status,
    required this.onView,
    required this.onStatusChange,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isPublished = status == ReviewStatus.published;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ActionButton(
          tooltip: 'View review',
          icon: Icons.visibility_outlined,
          iconColor: const Color(0xFF2E2926),
          backgroundColor: const Color(0xFFF3F1EF),
          onTap: onView,
        ),

        const SizedBox(width: 8),

        _ActionButton(
          tooltip: isPublished
              ? 'Hide review'
              : 'Publish review',
          icon: isPublished
              ? Icons.visibility_off_outlined
              : Icons.check_circle_outline_rounded,
          iconColor: isPublished
              ? const Color(0xFFB7791F)
              : const Color(0xFF23834A),
          backgroundColor: isPublished
              ? const Color(0xFFFFF4D9)
              : const Color(0xFFE8F7EE),
          onTap: onStatusChange,
        ),

        const SizedBox(width: 8),

        _ActionButton(
          tooltip: 'Delete review',
          icon: Icons.delete_outline_rounded,
          iconColor: const Color(0xFFC53030),
          backgroundColor: const Color(0xFFFDE8E8),
          onTap: onDelete,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.tooltip,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 38,
            height: 38,
            child: Icon(
              icon,
              size: 20,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}