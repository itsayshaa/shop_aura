import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class BrandStatusBadge extends StatefulWidget {
  final bool isActive;

  const BrandStatusBadge({
    super.key,
    required this.isActive,
  });

  @override
  State<BrandStatusBadge> createState() => _BrandStatusBadgeState();
}

class _BrandStatusBadgeState extends State<BrandStatusBadge> {
  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.isActive;

    final Color backgroundColor = isActive
        ? AppColors.primary.withOpacity(0.10)
        : Colors.grey.withOpacity(0.12);

    final Color contentColor = isActive
        ? AppColors.primary
        : AppColors.textGrey;

    final IconData statusIcon = isActive
        ? Icons.check_circle_outline_rounded
        : Icons.pause_circle_outline_rounded;

    final String statusText = isActive
        ? 'Active'
        : 'Inactive';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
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
              statusIcon,
              size: 16,
              color: contentColor,
            ),
            const SizedBox(width: 6),
            Text(
              statusText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: contentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}