import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/screens/offer_detail_screen.dart';
import 'package:loop/views/screens/wheel_screen.dart';
import 'package:loop/views/widgets/offer_card.dart';
import 'package:loop/views/widgets/shop_card.dart';
import 'package:loop/views/widgets/stamp_card.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _shopScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _shopScrollController.addListener(_onShopScroll);
  }

  void _onShopScroll() {
    final provider = context.read<DashboardProvider>();
    if (_shopScrollController.position.pixels >=
        _shopScrollController.position.maxScrollExtent - 200) {
      provider.loadMoreShops();
    }
  }

  @override
  void dispose() {
    _shopScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          toolbarHeight: 1.h,
          automaticallyImplyLeading: false,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.to(() => const WheelScreen()),
          backgroundColor: ColorPalette.primary,
          child: Image.asset(
            "assets/images/wheel.png",
            width: 10.w,
            height: 10.w,
          ),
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
                      fontSize: 20.sp,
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
                SizedBox(height: 1.h),
                Text(
                  "Shops",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(
                  height: 20.h,
                  child: ClipRRect(
                    clipBehavior: Clip.none,
                    child: ListView.separated(
                      controller: _shopScrollController,
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 1.h,
                      ),
                      itemCount:
                          dashboardProvider.stores.length +
                          (dashboardProvider.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == dashboardProvider.stores.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.w),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return ShopCard(store: dashboardProvider.stores[index]);
                      },
                      separatorBuilder: (context, _) => SizedBox(width: 3.w),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  "Offers",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
                ...dashboardProvider.categoryOffers
                    .where((c) => c.offers.isNotEmpty)
                    .map(
                      (category) => Padding(
                        padding: EdgeInsets.only(left: 3.w),
                        child: Column(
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
                                            onTap: () {
                                              final store = dashboardProvider
                                                  .storeByName(deal.shopName);
                                              Get.to(
                                                OfferDetailScreen(
                                                  imageUrl: deal.imageUrl,
                                                  storeName: deal.shopName,
                                                  description: deal.description,
                                                  store: store,
                                                  offerId: deal.id,
                                                  onRedeem: deal.id.isNotEmpty
                                                      ? () => dashboardProvider
                                                            .onRedeemOffer(
                                                              deal.id,
                                                              deal.description,
                                                            )
                                                      : null,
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
