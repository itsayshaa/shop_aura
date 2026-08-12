import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryFormActions extends StatefulWidget {
  final VoidCallback onCancel;
  final VoidCallback onSave;
  final String saveButtonText;
  final bool isLoading;

  const CategoryFormActions({
    super.key,
    required this.onCancel,
    required this.onSave,
    this.saveButtonText = 'Save Category',
    this.isLoading = false,
  });

  @override
  State<CategoryFormActions> createState() =>
      _CategoryFormActionsState();
}

class _CategoryFormActionsState
    extends State<CategoryFormActions> {
  bool _internalLoading = false;

  bool get _isLoading =>
      widget.isLoading || _internalLoading;

  Future<void> _handleSave() async {
    if (_isLoading) return;

    setState(() {
      _internalLoading = true;
    });

    try {
      widget.onSave();

      // Allows the loading state to be displayed.
      await Future.delayed(
        const Duration(milliseconds: 500),
      );
    } finally {
      if (mounted) {
        setState(() {
          _internalLoading = false;
        });
      }
    }
  }

  void _handleCancel() {
    if (_isLoading) return;

    widget.onCancel();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile =
            constraints.maxWidth < 550;

        if (isMobile) {
          return Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              _buildSaveButton(
                fullWidth: true,
              ),

              const SizedBox(height: 12),

              _buildCancelButton(
                fullWidth: true,
              ),
            ],
          );
        }

        return Row(
          mainAxisAlignment:
              MainAxisAlignment.end,
          children: [
            _buildCancelButton(),

            const SizedBox(width: 14),

            _buildSaveButton(),
          ],
        );
      },
    );
  }

  Widget _buildSaveButton({
    bool fullWidth = false,
  }) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: ElevatedButton.icon(
        onPressed:
            _isLoading ? null : _handleSave,
        icon: _isLoading
            ? const SizedBox(
                width: 19,
                height: 19,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(
                    Colors.white,
                  ),
                ),
              )
            : const Icon(
                Icons.save_rounded,
              ),
        label: Text(
          _isLoading
              ? 'Saving...'
              : widget.saveButtonText,
        ),
        style: _saveButtonStyle(),
      ),
    );
  }

  Widget _buildCancelButton({
    bool fullWidth = false,
  }) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: OutlinedButton(
        onPressed:
            _isLoading ? null : _handleCancel,
        style: _cancelButtonStyle(),
        child: const Text(
          'Cancel',
        ),
      ),
    );
  }

  ButtonStyle _saveButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      disabledBackgroundColor:
          AppColors.primary.withOpacity(0.55),
      disabledForegroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 17,
      ),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  ButtonStyle _cancelButtonStyle() {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.textDark,
      disabledForegroundColor:
          AppColors.textGrey,
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 17,
      ),
      side: BorderSide(
        color: Colors.grey.shade300,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}