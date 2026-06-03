import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:sizer/sizer.dart';

class RedeemPointsCard extends StatelessWidget {
  final double pointsBalance;
  final double cashValue;
  final int minRedemptionThreshold;
  final TextEditingController controller;
  final VoidCallback onRedeem;

  const RedeemPointsCard({
    super.key,
    required this.pointsBalance,
    required this.cashValue,
    required this.minRedemptionThreshold,
    required this.controller,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = cashValue > 0 ? (pointsBalance ~/ cashValue) : 0;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Current Points',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Text(
                  'Value',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  '${pointsBalance.toStringAsFixed(0)} pts',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Spacer(),
                Text(
                  '${cashValue.toStringAsFixed(2)} JD',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Points to redeem',
                hintText: 'Enter points',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: ColorPalette.primary),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onRedeem,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorPalette.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Generate QR',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            Center(
              child: Text(
                ratio > 0
                    ? '${ratio == 1 ? '1 point' : '$ratio points'} = 1 JD'
                    : '${pointsBalance.toStringAsFixed(0)} pts / ${cashValue.toStringAsFixed(2)} JD = 1 JD',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 1.h),
            Center(
              child: Text(
                'Min. redemption: $minRedemptionThreshold pts',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
