import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/store_model.dart';
import 'package:loop/views/screens/store_profile_screen.dart';
import 'package:loop/views/screens/wheel_screen.dart';
import 'package:loop/views/widgets/offer_card.dart';
import 'package:loop/views/widgets/stamp_card.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          toolbarHeight: 1.h,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 3.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (dashboardProvider.user?.stamps.isNotEmpty == true) ...[
                  SizedBox(height: 1.h),
                  Text(
                    "Stamps",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                    ),
                  ),
                  ClipRRect(
                    clipBehavior: Clip.none,
                    child: SizedBox(
                      height: 23.h,
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 1.h,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemCount: dashboardProvider.user!.stamps.length,
                        itemBuilder: (context, index) {
                          final stamp = dashboardProvider.user!.stamps[index];
                          return StampCard(stamp: stamp);
                        },
                        separatorBuilder: (context, _) => SizedBox(width: 4.w),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),
                ],
                ...dashboardProvider.categoryOffers
                    .where((c) => c.offers.isNotEmpty)
                    .map(
                      (category) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.h),
                          Text(
                            category.categoryName,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18.sp,
                            ),
                          ),
                          SizedBox(
                            height: 30.h,
                            child: ClipRRect(
                              clipBehavior: Clip.none,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: category.offers.length,
                                itemBuilder: (context, index) {
                                  final deal = category.offers[index];
                                  return Container(
                                    margin: EdgeInsets.only(right: 4.w),
                                    child: Align(
                                      alignment: Alignment.topCenter,
                                      child: SizedBox(
                                        width: 80.w,
                                        child: OfferCard(
                                          offer: deal,
                                          storeName: deal.shopName,
                                          onTap: () async {
                                            StoreModel? store =
                                                dashboardProvider.storeByName(
                                                  deal.shopName,
                                                );
                                            if (store != null) {
                                              store =
                                                  await dashboardProvider
                                                      .fetchShopStampsAndOffers(
                                                        store.id,
                                                      ) ??
                                                  store;
                                            }
                                            Get.to(
                                              StoreProfileScreen(
                                                store:
                                                    store ??
                                                    StoreModel(
                                                      id: '',
                                                      name: deal.shopName,
                                                    ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                Center(
                  child: SizedBox(
                    width: 50.w,
                    height: 50.w,
                    child: GestureDetector(
                      onTap: () => Get.to(() => const WheelScreen()),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: EdgeInsetsGeometry.all(2.w),
                          child: Column(
                            children: [
                              Image.asset(
                                "assets/images/wheel.png",
                                width: 30.w,
                                height: 30.w,
                              ),
                              Text(
                                '''Spin the wheel\nand win rewards!''',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
