import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/widgets/offer_card.dart';
import 'package:loop/views/widgets/social_media_button.dart';
import 'package:loop/views/widgets/stamp_card.dart';
import 'package:sizer/sizer.dart';

class StoreProfileScreen extends StatelessWidget {
  const StoreProfileScreen({super.key, required this.store});

  final StoreModel store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
        toolbarHeight: 7.h,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 24.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Image.asset(store.coverImageLink, fit: BoxFit.cover),
            ),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24.w,
                        height: 24.w,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: store.logoLink.isNotEmpty == true
                            ? Image.asset(store.logoLink, fit: BoxFit.cover)
                            : null,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              store.name,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              'Tags: ${store.formattedTags}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Builder(
                    builder: (context) {
                      final socialButtons = <SocialMediaButton>[];
                      final website = store.socialMediaLinks['website'];
                      final facebook = store.socialMediaLinks['facebook'];
                      final instagram = store.socialMediaLinks['instagram'];
                      final tiktok = store.socialMediaLinks['tiktok'];
                      if (website != null && website.isNotEmpty) {
                        socialButtons.add(
                          SocialMediaButton(icon: Icons.language, url: website),
                        );
                      }
                      if (facebook != null && facebook.isNotEmpty) {
                        socialButtons.add(
                          SocialMediaButton(
                            icon: Icons.facebook,
                            url: facebook,
                          ),
                        );
                      }
                      if (instagram != null && instagram.isNotEmpty) {
                        socialButtons.add(
                          SocialMediaButton(
                            icon: Icons.camera_alt_outlined,
                            url: instagram,
                          ),
                        );
                      }
                      if (tiktok != null && tiktok.isNotEmpty) {
                        socialButtons.add(
                          SocialMediaButton(icon: Icons.tiktok, url: tiktok),
                        );
                      }
                      if (socialButtons.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: socialButtons,
                      );
                    },
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    "Offers",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  if (store.offers.isEmpty)
                    const Text('No offers available yet.')
                  else
                    Column(
                      children: store.offers
                          .map(
                            (offer) => Column(
                              children: [
                                OfferCard(
                                  offer: offer,
                                  onTap: () {
                                    final store = stores.firstWhere(
                                      (store) => store.id == offer.storeId,
                                    );
                                    Get.to(StoreProfileScreen(store: store));
                                  },
                                ),
                                SizedBox(height: 1.h),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  SizedBox(height: 2.h),
                  Text(
                    'Stamps',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  if (store.stamps.isEmpty)
                    const Text('No stamps available yet')
                  else
                    SizedBox(
                      height: 20.5.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 1.h,
                        ),
                        itemCount: store.stamps.length,
                        itemBuilder: (context, index) {
                          final stamp = store.stamps[index];
                          return StampCard(
                            stamp: StampModel(
                              id: stamp.id,
                              storeId: stamp.storeId,
                              itemName: stamp.itemName,
                              description: stamp.description,
                              totalSlots: stamp.totalSlots,
                              completedSlots: 0,
                              icon: stamp.icon,
                              isCompleted: false,
                            ),
                          );
                        },
                        separatorBuilder: (context, _) => SizedBox(width: 4.w),
                      ),
                    ),
                  SizedBox(height: 3.h),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.withValues(alpha: 0.85),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.report),
                      label: const Text('Report Store'),
                    ),
                  ),
                  SizedBox(height: 6.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
