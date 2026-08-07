import 'package:flutter/material.dart';

class ReviewRatingStars extends StatelessWidget {
  final double rating;
  final double iconSize;
  final bool showRatingText;

  const ReviewRatingStars({
    super.key,
    required this.rating,
    this.iconSize = 18,
    this.showRatingText = true,
  });

  @override
  Widget build(BuildContext context) {
    final safeRating = rating.clamp(0.0, 5.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          final starNumber = index + 1;

          IconData icon;

          if (safeRating >= starNumber) {
            icon = Icons.star_rounded;
          } else if (safeRating >= starNumber - 0.5) {
            icon = Icons.star_half_rounded;
          } else {
            icon = Icons.star_border_rounded;
          }

          return Icon(
            icon,
            size: iconSize,
            color: Colors.amber.shade700,
          );
        }),

        if (showRatingText) ...[
          const SizedBox(width: 7),

          Text(
            safeRating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: iconSize * 0.78,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2E2926),
            ),
          ),
        ],
      ],
    );
  }
}