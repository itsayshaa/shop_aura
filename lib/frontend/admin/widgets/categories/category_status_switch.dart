import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryStatusSwitch extends StatefulWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const CategoryStatusSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  State<CategoryStatusSwitch> createState() =>
      _CategoryStatusSwitchState();
}

class _CategoryStatusSwitchState
    extends State<CategoryStatusSwitch> {
  late bool _isActive;

  @override
  void initState() {
    super.initState();

    _isActive = widget.isActive;
  }

  @override
  void didUpdateWidget(
    covariant CategoryStatusSwitch oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isActive != widget.isActive) {
      _isActive = widget.isActive;
    }
  }

  void _toggleStatus(bool value) {
    setState(() {
      _isActive = value;
    });

    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFB),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _isActive
                  ? Icons.check_circle_outline_rounded
                  : Icons.pause_circle_outline_rounded,
              color: AppColors.primary,
              size: 25,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Category Status',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 4),

                AnimatedSwitcher(
                  duration: const Duration(
                    milliseconds: 200,
                  ),
                  child: Text(
                    _isActive
                        ? 'This category is visible and active'
                        : 'This category is currently inactive',
                    key: ValueKey(_isActive),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Switch(
            value: _isActive,
            onChanged: _toggleStatus,
            activeColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor:
                Colors.grey.shade400,
          ),
        ],
      ),
    );
  }
}