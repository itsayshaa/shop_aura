import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';

class ReviewStatusBadge extends StatefulWidget {
  final ReviewStatus status;

  const ReviewStatusBadge({
    super.key,
    required this.status,
  });

  @override
  State<ReviewStatusBadge> createState() =>
      _ReviewStatusBadgeState();
}

class _ReviewStatusBadgeState
    extends State<ReviewStatusBadge> {
  late ReviewStatus _currentStatus;

  @override
  void initState() {
    super.initState();

    _currentStatus = widget.status;
  }

  @override
  void didUpdateWidget(
    covariant ReviewStatusBadge oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.status != widget.status) {
      setState(() {
        _currentStatus = widget.status;
      });
    }
  }

  _ReviewStatusData _getStatusData() {
    switch (_currentStatus) {
      case ReviewStatus.published:
        return const _ReviewStatusData(
          icon: Icons.check_circle_rounded,
          backgroundColor: Color(0xFFE8F7EE),
          textColor: Color(0xFF23834A),
        );

      case ReviewStatus.pending:
        return const _ReviewStatusData(
          icon: Icons.schedule_rounded,
          backgroundColor: Color(0xFFFFF4D9),
          textColor: Color(0xFFB7791F),
        );

      case ReviewStatus.hidden:
        return const _ReviewStatusData(
          icon: Icons.visibility_off_rounded,
          backgroundColor: Color(0xFFFDE8E8),
          textColor: Color(0xFFC53030),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusData = _getStatusData();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: statusData.backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Row(
          key: ValueKey(_currentStatus),
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              statusData.icon,
              size: 15,
              color: statusData.textColor,
            ),

            const SizedBox(width: 6),

            Text(
              _currentStatus.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: statusData.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewStatusData {
  final IconData icon;
  final Color backgroundColor;
  final Color textColor;

  const _ReviewStatusData({
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
  });
}