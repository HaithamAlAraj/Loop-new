import 'package:flutter/material.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/widgets/redeem_widgets/redeem_points_card.dart';
import 'package:loop/views/widgets/redeem_widgets/redeem_stamp_card.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class RedeemScreen extends StatelessWidget {
  const RedeemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          toolbarHeight: 1.h,
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.h),
              Text(
                'Completed Stamps',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 1.h),
              if (dashboardProvider.completedStamps.isEmpty)
                Text(
                  'No completed stamps yet.',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.65),
                    fontWeight: FontWeight.w500,
                  ),
                )
              else
                Column(
                  children: dashboardProvider.completedStamps.map((stamp) {
                    final storeName =
                        stamp.shopName ??
                        dashboardProvider.storeName(stamp.storeId);
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: RedeemStampCard(
                        stamp: stamp,
                        storeName: storeName,
                        onRedeem: () =>
                            dashboardProvider.onRedeemStamp(stamp, storeName),
                      ),
                    );
                  }).toList(),
                ),
              SizedBox(height: 2.h),
              Text(
                'Redeem Points',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 1.h),
              RedeemPointsCard(
                pointsBalance: dashboardProvider.pointsBalance,
                cashValue: dashboardProvider.cashValue,
                minRedemptionThreshold:
                    dashboardProvider.minRedemptionThreshold,
                controller: dashboardProvider.pointsController,
                onRedeem: () => dashboardProvider.onRedeemPoints(
                  dashboardProvider.pointsBalance,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
