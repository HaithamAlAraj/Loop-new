import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/stamp_model.dart';
import 'package:sizer/sizer.dart';

class RedeemStampCard extends StatelessWidget {
  final StampModel stamp;
  final String storeName;
  final VoidCallback onRedeem;

  const RedeemStampCard({
    super.key,
    required this.stamp,
    required this.storeName,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: Row(
          children: [
            Container(
              height: 15.w,
              width: 15.w,
              decoration: BoxDecoration(
                color: ColorPalette.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(stamp.icon, color: ColorPalette.primary, size: 9.w),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    storeName,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 0.2.h),
                  Text(
                    stamp.itemName,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    stamp.description ?? '',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onRedeem,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorPalette.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Redeem', style: TextStyle(fontSize: 17.sp)),
            ),
          ],
        ),
      ),
    );
  }
}
