import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/models/tag.dart';
import 'package:sizer/sizer.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.isSelected,
    required this.category,
    required this.onSelected,
  });

  final Tag category;
  final bool isSelected;
  final void Function(bool) onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: isSelected
          ? Icon(Icons.close, size: 3.h, color: Colors.red)
          : null,
      label: Text(StoreModel.formatTag(category)),
      showCheckmark: false,
      selected: isSelected,
      selectedColor: ColorPalette.primary.withValues(alpha: 0.12),
      labelStyle: TextStyle(
        color: ColorPalette.primary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
      ),
      onSelected: onSelected,
      side: BorderSide(
        color: isSelected ? ColorPalette.primary : Colors.grey.shade300,
      ),
    );
  }
}
