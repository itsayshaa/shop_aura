import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';

class ReviewActionButtons extends StatefulWidget {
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
  State<ReviewActionButtons> createState() =>
      _ReviewActionButtonsState();
}

class _ReviewActionButtonsState
    extends State<ReviewActionButtons> {
  late ReviewStatus _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.status;
  }

  @override
  void didUpdateWidget(
    covariant ReviewActionButtons oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    // Keep local state synchronized with the parent.
    if (oldWidget.status != widget.status) {
      _currentStatus = widget.status;
    }
  }

  void _handleStatusChange() {
    final isPublished =
        _currentStatus == ReviewStatus.published;

    setState(() {
      _currentStatus = isPublished
          ? ReviewStatus.hidden
          : ReviewStatus.published;
    });

    widget.onStatusChange();
  }

  @override
  Widget build(BuildContext context) {
    final isPublished =
        _currentStatus == ReviewStatus.published;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // VIEW
        _ActionButton(
          tooltip: 'View review',
          icon: Icons.visibility_outlined,
          iconColor: const Color(0xFF2E2926),
          backgroundColor: const Color(0xFFF3F1EF),
          onTap: widget.onView,
        ),

        const SizedBox(width: 8),

        // PUBLISH / HIDE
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
          onTap: _handleStatusChange,
        ),

        const SizedBox(width: 8),

        // DELETE
        _ActionButton(
          tooltip: 'Delete review',
          icon: Icons.delete_outline_rounded,
          iconColor: const Color(0xFFC53030),
          backgroundColor: const Color(0xFFFDE8E8),
          onTap: widget.onDelete,
        ),
      ],
    );
  }
}

class _ActionButton extends StatefulWidget {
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
  State<_ActionButton> createState() =>
      _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (!mounted) return;

    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: _isPressed
              ? widget.backgroundColor.withOpacity(0.65)
              : widget.backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            onTapDown: (_) => _setPressed(true),
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            borderRadius: BorderRadius.circular(10),
            child: Center(
              child: AnimatedSwitcher(
                duration:
                    const Duration(milliseconds: 150),
                child: Icon(
                  widget.icon,
                  key: ValueKey(widget.icon),
                  size: 20,
                  color: widget.iconColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}