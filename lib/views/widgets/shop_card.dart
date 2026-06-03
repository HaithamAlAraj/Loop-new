import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/screens/store_profile_screen.dart';
import 'package:loop/views/widgets/safe_network_image.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({super.key, required this.store});

  final StoreModel store;

  @override
  Widget build(BuildContext context) {
    final dashboardProvider = context.read<DashboardProvider>();
    return GestureDetector(
      onTap: () async {
        final updated = await dashboardProvider.fetchShopStampsAndOffers(
          store.id,
        );
        Get.to(StoreProfileScreen(store: updated ?? store));
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: Colors.grey.shade200,
        elevation: 2,
        child: Container(
          width: 28.w,
          padding: EdgeInsets.all(2.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 14.w,
                  height: 14.w,
                  color: Colors.grey.shade300,
                  alignment: Alignment.center,
                  child: SafeNetworkImage(
                    imageUrl: store.logoLink,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                store.name,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
