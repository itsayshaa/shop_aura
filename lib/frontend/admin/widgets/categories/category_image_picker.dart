import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryImagePicker
    extends StatefulWidget {
  final Uint8List? imageBytes;

  final String? imagePath;

  final String? imageName;

  final VoidCallback? onPickImage;

  final ValueChanged<String?>?
      onImageChanged;

  final VoidCallback? onRemoveImage;

  const CategoryImagePicker({
    super.key,

    this.imageBytes,

    this.imagePath,

    this.imageName,

    this.onPickImage,

    this.onImageChanged,

    this.onRemoveImage,
  });

  @override
  State<CategoryImagePicker>
      createState() =>
          _CategoryImagePickerState();
}

class _CategoryImagePickerState
    extends State<CategoryImagePicker> {
  Uint8List? _imageBytes;

  String? _imagePath;

  String? _imageName;

  @override
  void initState() {
    super.initState();

    _imageBytes =
        widget.imageBytes;

    _imagePath =
        widget.imagePath;

    _imageName =
        widget.imageName;
  }

  @override
  void didUpdateWidget(
    covariant CategoryImagePicker
        oldWidget,
  ) {
    super.didUpdateWidget(
      oldWidget,
    );

    if (oldWidget.imageBytes !=
        widget.imageBytes) {
      _imageBytes =
          widget.imageBytes;
    }

    if (oldWidget.imagePath !=
        widget.imagePath) {
      _imagePath =
          widget.imagePath;
    }

    if (oldWidget.imageName !=
        widget.imageName) {
      _imageName =
          widget.imageName;
    }
  }

  bool get _hasImage {
    return _imageBytes != null ||
        (_imagePath != null &&
            _imagePath!
                .trim()
                .isNotEmpty);
  }

  void _handlePickImage() {
    widget.onPickImage?.call();
  }

  void _handleRemoveImage() {
    setState(() {
      _imageBytes = null;
      _imagePath = null;
      _imageName = null;
    });

    widget.onImageChanged
        ?.call(null);

    widget.onRemoveImage
        ?.call();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        InkWell(
          onTap:
              _handlePickImage,

          borderRadius:
              BorderRadius.circular(14),

          child: Container(
            width:
                double.infinity,

            height: 210,

            decoration:
                BoxDecoration(
              color:
                  const Color(
                0xFFFAFAFB,
              ),

              borderRadius:
                  BorderRadius.circular(
                14,
              ),

              border:
                  Border.all(
                color: _hasImage
                    ? AppColors
                        .primary
                        .withOpacity(
                        0.35,
                      )
                    : Colors
                        .grey
                        .shade300,

                width: _hasImage
                    ? 1.5
                    : 1,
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
                    ? (_imageName
                                ?.trim()
                                .isNotEmpty ==
                            true
                        ? _imageName!
                        : 'Category image selected')
                    : 'No category image selected',

                maxLines: 1,

                overflow:
                    TextOverflow.ellipsis,

                style:
                    const TextStyle(
                  fontSize: 13,
                  color:
                      AppColors.textGrey,
                ),
              ),
            ),

            if (_hasImage)
              TextButton.icon(
                onPressed:
                    _handleRemoveImage,

                icon:
                    const Icon(
                  Icons
                      .delete_outline_rounded,
                  size: 18,
                  color:
                      Colors.red,
                ),

                label:
                    const Text(
                  'Remove',
                  style: TextStyle(
                    color:
                        Colors.red,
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
            color:
                AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildImagePreview() {
    return ClipRRect(
      borderRadius:
          BorderRadius.circular(13),

      child: Stack(
        fit: StackFit.expand,

        children: [
          // NEW IMAGE
          if (_imageBytes != null)
            Image.memory(
              _imageBytes!,

              fit: BoxFit.cover,

              errorBuilder:
                  (
                context,
                error,
                stackTrace,
              ) {
                return _buildImageError();
              },
            )

          // EXISTING NETWORK IMAGE
          else if (_imagePath != null &&
              (_imagePath!.startsWith(
                    'http://',
                  ) ||
                  _imagePath!
                      .startsWith(
                    'https://',
                  )))
            Image.network(
              _imagePath!,

              fit: BoxFit.cover,

              errorBuilder:
                  (
                context,
                error,
                stackTrace,
              ) {
                return _buildImageError();
              },
            )

          // UNKNOWN / UNSUPPORTED IMAGE
          else
            _buildImageError(),

          Positioned(
            right: 12,
            top: 12,

            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),

              decoration:
                  BoxDecoration(
                color: Colors.black
                    .withOpacity(
                  0.55,
                ),

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: const Row(
                mainAxisSize:
                    MainAxisSize.min,

                children: [
                  Icon(
                    Icons
                        .check_circle_outline,
                    color:
                        Colors.white,
                    size: 17,
                  ),

                  SizedBox(width: 5),

                  Text(
                    'Selected',
                    style:
                        TextStyle(
                      color:
                          Colors.white,
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w600,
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
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),

              decoration:
                  BoxDecoration(
                color: Colors.black
                    .withOpacity(
                  0.55,
                ),

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: const Text(
                'Tap to change image',
                style: TextStyle(
                  color:
                      Colors.white,
                  fontSize: 11,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadPlaceholder() {
    return const Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [
        Icon(
          Icons
              .cloud_upload_outlined,
          size: 48,
          color:
              AppColors.primary,
        ),

        SizedBox(height: 13),

        Text(
          'Click to upload category image',
          style: TextStyle(
            fontSize: 15,
            fontWeight:
                FontWeight.w700,
            color:
                AppColors.textDark,
          ),
        ),

        SizedBox(height: 6),

        Text(
          'Upload a clear image for this category',
          style: TextStyle(
            fontSize: 12,
            color:
                AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildImageError() {
    return const Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [
        Icon(
          Icons
              .broken_image_outlined,
          size: 45,
          color:
              AppColors.textGrey,
        ),

        SizedBox(height: 10),

        Text(
          'Unable to load image',
          style: TextStyle(
            color:
                AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}