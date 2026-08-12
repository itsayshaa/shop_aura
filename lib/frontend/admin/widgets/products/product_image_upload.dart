import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:shop_aura/frontend/admin/widgets/products/product_section_card.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class ProductImageUpload extends StatefulWidget {
  final ValueChanged<File>? onImageSelected;

  const ProductImageUpload({
    super.key,
    this.onImageSelected,
  });

  @override
  State<ProductImageUpload> createState() =>
      _ProductImageUploadState();
}

class _ProductImageUploadState
    extends State<ProductImageUpload> {
  final ImagePicker _picker = ImagePicker();

  File? _selectedImage;

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (pickedFile == null) {
        return;
      }

      final File imageFile = File(pickedFile.path);

      setState(() {
        _selectedImage = imageFile;
      });

      widget.onImageSelected?.call(imageFile);
    } catch (e) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to select image: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ProductSectionCard(
      title: 'Product Images',
      child: InkWell(
        onTap: _pickImage,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),
          child: _selectedImage == null
              ? const Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 42,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Click to upload product image',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'PNG, JPG or WEBP',
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    _selectedImage!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
        ),
      ),
    );
  }
}