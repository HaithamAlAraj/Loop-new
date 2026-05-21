import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/screens/store_profile_screen.dart';
import 'package:loop/views/widgets/safe_network_image.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class StoreTile extends StatelessWidget {
  const StoreTile({super.key, required this.store});

  final StoreModel store;

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = context.read<DashboardProvider>();
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 16.w,
          height: 16.w,
          color: ColorPalette.primary.withValues(alpha: 0.12),
          alignment: Alignment.center,
          child: SafeNetworkImage(imageUrl: store.logoLink, fit: BoxFit.contain),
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
      onTap: () async {
        final updated = await dashboardProvider.fetchShopStampsAndOffers(store.id);
        Get.to(StoreProfileScreen(store: updated ?? store));
      },
    );
  }
}
