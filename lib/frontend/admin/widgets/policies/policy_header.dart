import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class PolicyHeader extends StatefulWidget {
  final VoidCallback onSave;

  final String title;
  final String description;
  final String saveButtonText;

  const PolicyHeader({
    super.key,
    required this.onSave,
    this.title = 'Policies',
    this.description =
        'Manage all legal policies shown in your Shop Aura application.',
    this.saveButtonText = 'Save Changes',
  });

  @override
  State<PolicyHeader> createState() => _PolicyHeaderState();
}

class _PolicyHeaderState extends State<PolicyHeader> {
  bool _isSaving = false;

  Future<void> _handleSave() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      widget.onSave();

      // Keeps the loading state visible briefly.
      await Future<void>.delayed(
        const Duration(milliseconds: 500),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Widget _buildSaveButton({
    required bool isMobile,
  }) {
    return SizedBox(
      width: isMobile ? double.infinity : null,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: _isSaving ? null : _handleSave,
        icon: _isSaving
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(
                Icons.save_outlined,
              ),
        label: Text(
          _isSaving
              ? 'Saving...'
              : widget.saveButtonText,
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor:
              AppColors.primary.withOpacity(0.6),
          disabledForegroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 18 : 22,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                widget.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textGrey,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              _buildSaveButton(
                isMobile: true,
              ),
            ],
          );
        }

        return Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),

            _buildSaveButton(
              isMobile: false,
            ),
          ],
        );
      },
    );
  }
}