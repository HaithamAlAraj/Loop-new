import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/screens/store_profile_screen.dart';
import 'package:loop/views/widgets/safe_network_image.dart';
import 'package:sizer/sizer.dart';

class OfferDetailScreen extends StatelessWidget {
  final String imageUrl;
  final String storeName;
  final String description;
  final StoreModel? store;
  final String offerId;
  final VoidCallback? onRedeem;

  const OfferDetailScreen({
    super.key,
    required this.imageUrl,
    required this.storeName,
    required this.description,
    this.store,
    this.offerId = '',
    this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
        title: const Text('Offer Details'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 30.h,
                color: Colors.grey.shade300,
                child: imageUrl.isEmpty
                    ? const Center(
                        child: Text(
                          "Image not found",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      )
                    : SafeNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              storeName,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20.sp),
            ),
            SizedBox(height: 1.h),
            Text(
              description,
              style: TextStyle(fontSize: 16.sp, color: Colors.black87),
            ),
            SizedBox(height: 4.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (store != null) {
                    Get.to(() => StoreProfileScreen(store: store!));
                  }
                },
                icon: const Icon(Icons.store),
                label: const Text('Go to Store Profile'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorPalette.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onRedeem,
                icon: const Icon(Icons.redeem),
                label: const Text('Redeem Offer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
