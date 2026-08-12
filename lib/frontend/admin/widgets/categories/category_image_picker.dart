import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryImagePicker extends StatefulWidget {
  final String? imagePath;
  final VoidCallback? onPickImage;
  final ValueChanged<String?>? onImageChanged;
  final VoidCallback? onRemoveImage;

  const CategoryImagePicker({
    super.key,
    this.imagePath,
    this.onPickImage,
    this.onImageChanged,
    this.onRemoveImage,
  });

  @override
  State<CategoryImagePicker> createState() =>
      _CategoryImagePickerState();
}

class _CategoryImagePickerState
    extends State<CategoryImagePicker> {
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _imagePath = widget.imagePath;
  }

  @override
  void didUpdateWidget(
    covariant CategoryImagePicker oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.imagePath != widget.imagePath) {
      _imagePath = widget.imagePath;
    }
  }

  bool get _hasImage {
    return _imagePath != null &&
        _imagePath!.trim().isNotEmpty;
  }

  void _handlePickImage() {
    widget.onPickImage?.call();
  }

  void _handleRemoveImage() {
    setState(() {
      _imagePath = null;
    });

    widget.onImageChanged?.call(null);
    widget.onRemoveImage?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: _handlePickImage,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: double.infinity,
            height: 210,
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFB),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _hasImage
                    ? AppColors.primary.withOpacity(0.35)
                    : Colors.grey.shade300,
                width: _hasImage ? 1.5 : 1,
              ),
            ),
            child: _hasImage
                ? _buildImagePreview()
                : _buildUploadPlaceholder(),
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: Text(
                _hasImage
                    ? 'Category image selected'
                    : 'No category image selected',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textGrey,
                ),
              ),
            ),

            if (_hasImage)
              TextButton.icon(
                onPressed: _handleRemoveImage,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: Colors.red,
                ),
                label: const Text(
                  'Remove',
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 3),

        const Text(
          'Supported formats: JPG, PNG and WEBP',
          style: TextStyle(
            fontSize: 11,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildUploadPlaceholder() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.cloud_upload_outlined,
          size: 48,
          color: AppColors.primary,
        ),

        SizedBox(height: 13),

        Text(
          'Click to upload category image',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),

        SizedBox(height: 6),

        Text(
          'Upload a clear image for this category',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildImagePreview() {
    final path = _imagePath!;

    final isNetworkImage =
        path.startsWith('http://') ||
        path.startsWith('https://');

    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: Stack(
        fit: StackFit.expand,
        children: [
          isNetworkImage
              ? Image.network(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return _buildImageError();
                  },
                )
              : Image.file(
                  File(path),
                  fit: BoxFit.cover,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return _buildImageError();
                  },
                ),

          Positioned(
            right: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.55),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 17,
                  ),

                  SizedBox(width: 5),

                  Text(
                    'Selected',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.55),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Tap to change image',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageError() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.broken_image_outlined,
          size: 45,
          color: AppColors.textGrey,
        ),

        SizedBox(height: 10),

        Text(
          'Unable to load image',
          style: TextStyle(
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}