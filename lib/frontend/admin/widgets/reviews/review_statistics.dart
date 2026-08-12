import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ReviewStatistics extends StatefulWidget {
  final int total;
  final int published;
  final int pending;
  final int hidden;

  const ReviewStatistics({
    super.key,
    required this.total,
    required this.published,
    required this.pending,
    required this.hidden,
  });

  @override
  State<ReviewStatistics> createState() =>
      _ReviewStatisticsState();
}

class _ReviewStatisticsState
    extends State<ReviewStatistics> {
  late int _total;
  late int _published;
  late int _pending;
  late int _hidden;

  @override
  void initState() {
    super.initState();

    _updateStatistics();
  }

  @override
  void didUpdateWidget(
    covariant ReviewStatistics oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.total != widget.total ||
        oldWidget.published != widget.published ||
        oldWidget.pending != widget.pending ||
        oldWidget.hidden != widget.hidden) {
      setState(() {
        _updateStatistics();
      });
    }
  }

  void _updateStatistics() {
    _total = widget.total;
    _published = widget.published;
    _pending = widget.pending;
    _hidden = widget.hidden;
  }

  List<_StatCard> _buildCards() {
    return [
      _StatCard(
        title: 'Total Reviews',
        value: _total.toString(),
        icon: Icons.rate_review_outlined,
      ),
      _StatCard(
        title: 'Published',
        value: _published.toString(),
        icon: Icons.check_circle_outline,
      ),
      _StatCard(
        title: 'Pending',
        value: _pending.toString(),
        icon: Icons.hourglass_empty,
      ),
      _StatCard(
        title: 'Hidden',
        value: _hidden.toString(),
        icon: Icons.visibility_off_outlined,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final cards = _buildCards();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Mobile
        if (constraints.maxWidth < 650) {
          return GridView.builder(
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            itemCount: cards.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.45,
            ),
            itemBuilder: (context, index) {
              return cards[index];
            },
          );
        }

        // Tablet
        if (constraints.maxWidth < 1100) {
          return GridView.builder(
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            itemCount: cards.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.8,
            ),
            itemBuilder: (context, index) {
              return cards[index];
            },
          );
        }

        // Desktop
        return Row(
          children: List.generate(
            cards.length,
            (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right:
                        index == cards.length - 1
                            ? 0
                            : 16,
                  ),
                  child: cards[index],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _StatCard extends StatefulWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  State<_StatCard> createState() =>
      _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  late String _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  void didUpdateWidget(
    covariant _StatCard oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.value != widget.value) {
      setState(() {
        _value = widget.value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary
                  .withOpacity(.08),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              widget.icon,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Text(
                  _value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  widget.title,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color:
                        AppColors.textGrey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}