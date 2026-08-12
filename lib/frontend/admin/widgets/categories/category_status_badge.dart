import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryStatusBadge extends StatefulWidget {
  final bool isActive;

  const CategoryStatusBadge({
    super.key,
    required this.isActive,
  });

  @override
  State<CategoryStatusBadge> createState() =>
      _CategoryStatusBadgeState();
}

class _CategoryStatusBadgeState
    extends State<CategoryStatusBadge> {
  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.isActive;

    final Color backgroundColor = isActive
        ? AppColors.primary.withOpacity(0.10)
        : Colors.grey.withOpacity(0.12);

    final Color textColor = isActive
        ? AppColors.primary
        : AppColors.textGrey;

    final IconData icon = isActive
        ? Icons.check_circle_outline_rounded
        : Icons.pause_circle_outline_rounded;

    final String label = isActive
        ? 'Active'
        : 'Inactive';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Row(
          key: ValueKey(isActive),
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: textColor,
            ),

            const SizedBox(width: 6),

            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}