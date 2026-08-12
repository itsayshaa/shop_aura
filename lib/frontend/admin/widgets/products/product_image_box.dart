import 'dart:io';

import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/theme/app_colors.dart';

class ProductImageBox extends StatelessWidget {
  const ProductImageBox({
    super.key,
    this.size = 55,
    this.image,
  });

  final double size;
  final File? image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: image != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                image!,
                width: size,
                height: size,
                fit: BoxFit.cover,
              ),
            )
          : Icon(
              Icons.inventory_2_outlined,
              color: AppColors.primary,
              size: size * 0.49,
            ),
    );
  }
}