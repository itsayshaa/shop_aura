import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class PolicyEmptyState extends StatefulWidget {
  final VoidCallback? onRefresh;

  final String title;
  final String message;
  final IconData icon;
  final String buttonText;

  const PolicyEmptyState({
    super.key,
    this.onRefresh,
    this.title = 'No Policies Found',
    this.message =
        'There are currently no policies available.\n'
        'Create or import your policies to display them here.',
    this.icon = Icons.gavel_outlined,
    this.buttonText = 'Refresh',
  });

  @override
  State<PolicyEmptyState> createState() =>
      _PolicyEmptyStateState();
}

class _PolicyEmptyStateState
    extends State<PolicyEmptyState> {
  bool _isRefreshing = false;

  Future<void> _handleRefresh() async {
    if (_isRefreshing || widget.onRefresh == null) {
      return;
    }

    setState(() {
      _isRefreshing = true;
    });

    try {
      widget.onRefresh?.call();

      // Small delay so the loading state is visible.
      await Future<void>.delayed(
        const Duration(milliseconds: 400),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isRefreshing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasRefreshButton =
        widget.onRefresh != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 60,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.icon,
              size: 42,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 24),

          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            widget.message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textGrey,
            ),
          ),

          if (hasRefreshButton) ...[
            const SizedBox(height: 28),

            SizedBox(
              height: 46,
              child: OutlinedButton.icon(
                onPressed:
                    _isRefreshing
                        ? null
                        : _handleRefresh,
                icon: _isRefreshing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : const Icon(
                        Icons.refresh_rounded,
                      ),
                label: Text(
                  _isRefreshing
                      ? 'Refreshing...'
                      : widget.buttonText,
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      AppColors.primary,
                  disabledForegroundColor:
                      AppColors.primary
                          .withOpacity(.5),
                  side: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}