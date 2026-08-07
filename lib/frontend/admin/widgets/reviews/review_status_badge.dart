import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/review_model.dart';

class ReviewStatusBadge extends StatelessWidget {
  final ReviewStatus status;

  const ReviewStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final statusData = _getStatusData();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: statusData.backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusData.icon,
            size: 15,
            color: statusData.textColor,
          ),

          const SizedBox(width: 6),

          Text(
            status.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: statusData.textColor,
            ),
          ),
        ],
      ),
    );
  }

  _ReviewStatusData _getStatusData() {
    switch (status) {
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