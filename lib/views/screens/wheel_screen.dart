import 'package:flutter/material.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:spinning_wheel/spinning_wheel.dart';

class WheelScreen extends StatefulWidget {
  const WheelScreen({super.key});

  @override
  State<WheelScreen> createState() => _WheelScreenState();
}

class _WheelScreenState extends State<WheelScreen> {
  final SpinnerController controller = SpinnerController();
  int? reward;
  List<WheelSegment> segments = [
    WheelSegment("5 points", 5, color: Colors.orange, probability: 0.166),
    WheelSegment("10 points", 10, color: Colors.blue, probability: 0.166),
    WheelSegment("3 points", 3, color: Colors.red[200], probability: 0.166),
    WheelSegment("2 points", 2, color: Colors.purple[300], probability: 0.166),
    WheelSegment("20 points", 20, color: Colors.green, probability: 0.166),
    WheelSegment("No reward", 0, color: Colors.yellow[700], probability: 0.166),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.ternary,
      appBar: AppBar(
        title: const Text('Wheel of Fortune'),
        centerTitle: true,
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SpinnerWheel(
              controller: controller,
              segments: segments,
              slicePadding: const EdgeInsets.only(
                top: 20,
                bottom: 10,
                left: 5,
                right: 5,
              ),
              labelStyle: const WheelLabelStyle(
                labelStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                angle: 0.0,
              ),
              onComplete: (result, index) {
                setState(() {
                  reward = int.parse(result.label[0]);
                  final authProvider = context.read<AuthProvider>();
                  authProvider.user = authProvider.user!.copyWith(
                    points: authProvider.user!.points + reward!,
                  );
                  authProvider.addPoints(reward!);
                });
              },
            ),
            SizedBox(height: 3.h),
            if (reward != null)
              Container(
                decoration: BoxDecoration(
                  color: ColorPalette.primary.withAlpha(100),
                  border: Border.all(color: ColorPalette.secondary),
                  borderRadius: BorderRadius.circular(8),
                ),
                width: 42.w,
                height: 5.h,
                child: Center(
                  child: Text(
                    "You won $reward points!",
                    style: TextStyle(color: Colors.white, fontSize: 18.sp),
                  ),
                ),
              ),
            if (reward != null) SizedBox(height: 3.h),
            if (reward == null)
              ElevatedButton(
                onPressed: () => controller.startSpin(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorPalette.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    vertical: 2.h,
                    horizontal: 20.w,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text("Spin!", style: TextStyle(fontSize: 18.sp)),
              ),
          ],
        ),
      ),
    );
  }
}
