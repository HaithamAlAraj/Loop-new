import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/models/user_model.dart';
import 'package:sizer/sizer.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final fullName = '${user.firstName} ${user.lastName}'.trim();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 14.w,
          backgroundColor: Colors.grey.shade300,
          child: Text(
            fullName[0].toUpperCase(),
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: ColorPalette.primary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          fullName,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          '@${fullName.replaceAll(RegExp(r'\s+'), '')}',
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}
