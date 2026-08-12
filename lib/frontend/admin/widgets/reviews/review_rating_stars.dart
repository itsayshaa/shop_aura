import 'package:flutter/material.dart';

class ReviewRatingStars extends StatefulWidget {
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
  State<ReviewRatingStars> createState() =>
      _ReviewRatingStarsState();
}

class _ReviewRatingStarsState
    extends State<ReviewRatingStars> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = _safeRating(widget.rating);
  }

  @override
  void didUpdateWidget(
    covariant ReviewRatingStars oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.rating != widget.rating) {
      setState(() {
        _currentRating = _safeRating(widget.rating);
      });
    }
  }

  double _safeRating(double rating) {
    return rating.clamp(0.0, 5.0).toDouble();
  }

  IconData _getStarIcon(int index) {
    final starNumber = index + 1;

    if (_currentRating >= starNumber) {
      return Icons.star_rounded;
    }

    if (_currentRating >= starNumber - 0.5) {
      return Icons.star_half_rounded;
    }

    return Icons.star_border_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(
          5,
          (index) {
            return Icon(
              _getStarIcon(index),
              size: widget.iconSize,
              color: Colors.amber.shade700,
            );
          },
        ),

        if (widget.showRatingText) ...[
          const SizedBox(width: 7),

          Text(
            _currentRating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: widget.iconSize * 0.78,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2E2926),
            ),
          ),
        ],
      ],
    );
  }
}