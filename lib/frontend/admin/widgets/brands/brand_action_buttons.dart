import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class BrandActionButtons extends StatefulWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const BrandActionButtons({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<BrandActionButtons> createState() =>
      _BrandActionButtonsState();
}

class _BrandActionButtonsState
    extends State<BrandActionButtons> {
  String? _pressedAction;
  String? _hoveredAction;

  void _setPressed(String action, bool pressed) {
    if (!mounted) return;

    setState(() {
      _pressedAction = pressed ? action : null;
    });
  }

  void _setHovered(String action, bool hovered) {
    if (!mounted) return;

    setState(() {
      _hoveredAction = hovered ? action : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildActionButton(
          action: 'edit',
          icon: Icons.edit_outlined,
          iconColor: AppColors.primary,
          backgroundColor:
              AppColors.primary.withOpacity(0.08),
          hoverColor:
              AppColors.primary.withOpacity(0.15),
          tooltip: 'Edit Brand',
          onPressed: widget.onEdit,
        ),

        const SizedBox(width: 8),

        _buildActionButton(
          action: 'delete',
          icon: Icons.delete_outline_rounded,
          iconColor: Colors.red,
          backgroundColor:
              Colors.red.withOpacity(0.08),
          hoverColor:
              Colors.red.withOpacity(0.15),
          tooltip: 'Delete Brand',
          onPressed: widget.onDelete,
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String action,
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required Color hoverColor,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    final bool isHovered =
        _hoveredAction == action;

    final bool isPressed =
        _pressedAction == action;

    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          _setHovered(action, true);
        },
        onExit: (_) {
          _setHovered(action, false);
        },
        child: GestureDetector(
          onTapDown: (_) {
            _setPressed(action, true);
          },
          onTapUp: (_) {
            _setPressed(action, false);
          },
          onTapCancel: () {
            _setPressed(action, false);
          },
          onTap: onPressed,
          child: AnimatedContainer(
            duration:
                const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            width: isPressed ? 37 : 40,
            height: isPressed ? 37 : 40,
            decoration: BoxDecoration(
              color: isHovered || isPressed
                  ? hoverColor
                  : backgroundColor,
              borderRadius:
                  BorderRadius.circular(10),
            ),
            child: AnimatedScale(
              duration:
                  const Duration(milliseconds: 120),
              scale: isPressed ? 0.90 : 1.0,
              child: Icon(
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