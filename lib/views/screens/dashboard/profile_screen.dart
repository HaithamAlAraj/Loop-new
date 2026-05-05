import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/screens/profile/refer_screen.dart';
import 'package:loop/views/screens/profile/settings_screen.dart';
import 'package:loop/views/screens/profile/support_screen.dart';
import 'package:loop/views/widgets/profile_widgets/profile_header.dart';
import 'package:loop/views/widgets/profile_widgets/profile_menu_row.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          toolbarHeight: 7.h,
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: dashboardProvider.openEditUser,
              icon: const Icon(Icons.edit, color: Colors.white),
            ),
            SizedBox(width: 1.w),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ProfileHeader(user: dashboardProvider.user!),
                  SizedBox(height: 3.5.h),
                  ProfileMenuRow(
                    left: 'Refer a friend',
                    right: '',
                    onTap: () => Get.to(() => const ReferScreen()),
                  ),
                  SizedBox(height: 2.h),
                  ProfileMenuRow(
                    left: 'Settings',
                    right: '',
                    onTap: () => Get.to(() => const SettingsScreen()),
                  ),
                  SizedBox(height: 10),
                  ProfileMenuRow(
                    left: 'Help and Support',
                    right: '',
                    onTap: () => Get.to(() => const SupportScreen()),
                  ),
                ],
              ),
            ),
            Spacer(),
            ElevatedButton.icon(
              onPressed: authProvider.logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.withValues(alpha: 0.85),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Log out'),
            ),
            SizedBox(height: 3.h),
          ],
        ),
      ),
    );
  }
}
