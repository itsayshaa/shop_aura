import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class BrandImagePicker extends StatelessWidget {
  final String title;
  final String? imagePath;
  final VoidCallback? onPickImage;
  final VoidCallback? onRemoveImage;

  const BrandImagePicker({
    super.key,
    required this.title,
    this.imagePath,
    this.onPickImage,
    this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage =
        imagePath != null && imagePath!.trim().isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 18),

          InkWell(
            onTap: onPickImage,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: double.infinity,
              height: 210,
              decoration: BoxDecoration(
                color: const Color(0xFFF9F9FA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: hasImage
                      ? AppColors.primary.withOpacity(0.35)
                      : Colors.grey.shade300,
                  width: hasImage ? 1.5 : 1,
                ),
              ),
              child: hasImage
                  ? _buildImagePreview()
                  : _buildUploadContent(),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: Text(
                  hasImage
                      ? 'Brand logo selected'
                      : 'No brand logo selected',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textGrey,
                  ),
                ),
              ),

              if (hasImage && onRemoveImage != null)
                TextButton.icon(
                  onPressed: onRemoveImage,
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
            'Upload a clear brand logo. PNG, JPG, or WEBP formats are recommended.',
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview() {
    final path = imagePath!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildImage(path),

          Positioned(
            top: 12,
            right: 12,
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
        ],
      ),
    );
  }

  Widget _buildImage(String path) {
    final isNetworkImage =
        path.startsWith('http://') ||
        path.startsWith('https://');

    if (isNetworkImage) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return _buildImageError();
        },
      );
    }

    return Image.file(
      File(path),
      fit: BoxFit.contain,
      errorBuilder: (
        context,
        error,
        stackTrace,
      ) {
        return _buildImageError();
      },
    );
  }

 Widget _buildUploadContent() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.09),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.cloud_upload_outlined,
          size: 29,
          color: AppColors.primary,
        ),
      ),

      const SizedBox(height: 13),

      const Text(
        'Upload Brand Logo',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      ),

      const SizedBox(height: 5),

      const Text(
        'Click to choose an image',
        style: TextStyle(
          fontSize: 12,
          color: AppColors.textGrey,
        ),
      ),
    ],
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