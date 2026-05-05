import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/screens/store_profile_screen.dart';
import 'package:sizer/sizer.dart';

class StoreTile extends StatelessWidget {
  const StoreTile({super.key, required this.store});

  final StoreModel store;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 16.w,
        height: 16.w,
        decoration: BoxDecoration(
          color: ColorPalette.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        alignment: Alignment.center,
        child: Image.asset(
          store.logoLink,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) {
            return const Icon(Icons.error, color: ColorPalette.primary);
          },
        ),
      ),
      title: Text(
        store.name,
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18.sp),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        store.formattedTags,
        style: TextStyle(fontSize: 15.sp),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Get.to(StoreProfileScreen(store: store)),
    );
  }
}
