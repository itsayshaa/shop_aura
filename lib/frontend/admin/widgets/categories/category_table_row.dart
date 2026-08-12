import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/category_model.dart';
import 'package:shop_aura/frontend/admin/widgets/categories/category_action_buttons.dart';
import 'package:shop_aura/frontend/admin/widgets/categories/category_status_badge.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class CategoryTableRow
    extends StatefulWidget {
  final CategoryModel category;

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CategoryTableRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<CategoryTableRow>
      createState() =>
          _CategoryTableRowState();
}

class _CategoryTableRowState
    extends State<CategoryTableRow> {
  late CategoryModel _category;

  @override
  void initState() {
    super.initState();

    _category =
        widget.category;
  }

  @override
  void didUpdateWidget(
    covariant CategoryTableRow
        oldWidget,
  ) {
    super.didUpdateWidget(
      oldWidget,
    );

    if (oldWidget.category !=
        widget.category) {
      setState(() {
        _category =
            widget.category;
      });
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      height: 96,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 22,
      ),

      decoration:
          BoxDecoration(
        color: Colors.white,

        border: Border(
          bottom: BorderSide(
            color:
                Colors.grey.shade200,
          ),
        ),
      ),

      child: Row(
        children: [
          SizedBox(
            width: 82,
            child:
                _buildCategoryImage(),
          ),

          Expanded(
            flex: 3,
            child: Text(
              _category.name,

              maxLines: 2,

              overflow:
                  TextOverflow.ellipsis,

              style:
                  const TextStyle(
                fontSize: 15,
                fontWeight:
                    FontWeight.w700,
                color:
                    AppColors.textDark,
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              _category.slug,

              maxLines: 1,

              overflow:
                  TextOverflow.ellipsis,

              style:
                  const TextStyle(
                fontSize: 14,
                color:
                    AppColors.textGrey,
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              _category.parentName,

              maxLines: 1,

              overflow:
                  TextOverflow.ellipsis,

              style:
                  const TextStyle(
                fontSize: 14,
                color:
                    AppColors.textDark,
              ),
            ),
          ),

          SizedBox(
            width: 105,
            child: Text(
              '${_category.productCount}',

              style:
                  const TextStyle(
                fontSize: 14,
                fontWeight:
                    FontWeight.w600,
                color:
                    AppColors.textDark,
              ),
            ),
          ),

          SizedBox(
            width: 145,
            child:
                CategoryStatusBadge(
              isActive:
                  _category.isActive,
            ),
          ),

          SizedBox(
            width: 110,
            child:
                CategoryActionButtons(
              onEdit:
                  widget.onEdit,

              onDelete:
                  widget.onDelete,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryImage() {
    final imageBytes =
        _category.imageBytes;

    final imagePath =
        _category.imagePath;

    // New image selected during
    // this session.
    if (imageBytes != null) {
      return ClipRRect(
        borderRadius:
            BorderRadius.circular(
          12,
        ),

        child: Image.memory(
          imageBytes,

          width: 58,
          height: 58,

          fit: BoxFit.cover,

          errorBuilder:
              (
            context,
            error,
            stackTrace,
          ) {
            return _imagePlaceholder();
          },
        ),
      );
    }

    // No existing image.
    if (imagePath == null ||
        imagePath.trim().isEmpty) {
      return _imagePlaceholder();
    }

    // Existing stored image.
    final isNetworkImage =
        imagePath.startsWith(
              'http://',
            ) ||
            imagePath.startsWith(
              'https://',
            );

    if (!isNetworkImage) {
      return _imagePlaceholder();
    }

    return ClipRRect(
      borderRadius:
          BorderRadius.circular(
        12,
      ),

      child: Image.network(
        imagePath,

        width: 58,
        height: 58,

        fit: BoxFit.cover,

        errorBuilder:
            (
          context,
          error,
          stackTrace,
        ) {
          return _imagePlaceholder();
        },
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: 58,
      height: 58,

      decoration:
          BoxDecoration(
        color: AppColors.primary
            .withOpacity(0.08),

        borderRadius:
            BorderRadius.circular(
          12,
        ),
      ),

      child: const Icon(
        Icons.category_outlined,
        color:
            AppColors.primary,
        size: 27,
      ),
    );
  }
}