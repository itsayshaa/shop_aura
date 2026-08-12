import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class BrandStatusSwitch extends StatefulWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const BrandStatusSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  State<BrandStatusSwitch> createState() => _BrandStatusSwitchState();
}

class _BrandStatusSwitchState extends State<BrandStatusSwitch> {
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    _isActive = widget.isActive;
  }

  @override
  void didUpdateWidget(covariant BrandStatusSwitch oldWidget) {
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
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: _isActive
                  ? AppColors.primary.withOpacity(0.09)
                  : Colors.grey.withOpacity(0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              _isActive
                  ? Icons.toggle_on_outlined
                  : Icons.toggle_off_outlined,
              color: _isActive
                  ? AppColors.primary
                  : AppColors.textGrey,
              size: 27,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Brand Status',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 4),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    _isActive
                        ? 'This brand is currently active'
                        : 'This brand is currently inactive',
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
            inactiveTrackColor: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }
}