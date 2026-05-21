import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/controllers/auth_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/widgets/custom_textfield.dart';
import 'package:loop/views/widgets/auth_widgets/glow_blob.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class SignupDetailsScreen extends StatefulWidget {
  const SignupDetailsScreen({super.key});

  @override
  State<SignupDetailsScreen> createState() => _SignupDetailsScreenState();
}

class _SignupDetailsScreenState extends State<SignupDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> fadeIn;
  late final Animation<Offset> slideUp;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    fadeIn = CurvedAnimation(parent: controller, curve: Curves.easeOutCubic);
    slideUp = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) => Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 15, 32, 39),
                    Color.fromARGB(255, 59, 107, 128),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -40,
              left: -30,
              child: GlowBlob(
                size: 50.w,
                color: const Color(0xFF3A7BD5).withValues(alpha: 0.35),
              ),
            ),
            Positioned(
              bottom: -60,
              right: -40,
              child: GlowBlob(
                size: 60.w,
                color: const Color(0xFF00D2FF).withValues(alpha: 0.25),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 7.w),
                child: FadeTransition(
                  opacity: fadeIn,
                  child: SlideTransition(
                    position: slideUp,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 30,
                            offset: Offset(0, 18),
                          ),
                        ],
                      ),
                      child: Form(
                        key: authProvider.signupDetailsFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 6.w,
                                  backgroundColor: Color(0xFF0F2027),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.white,
                                    size: 6.w,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Expanded(
                                  child: Text(
                                    'Almost done',
                                    style: TextStyle(
                                      color: Color(0xFF0E1C24),
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              'Tell us a bit about yourself.',
                              style: TextStyle(
                                color: Color(0xFF516D7B),
                                fontSize: 17.sp,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextfield(
                                    label: 'First Name',
                                    hint: 'John',
                                    prefixIcon: Icons.person,
                                    controller:
                                        authProvider.firstNameController,
                                    validator: authProvider.nameValidator,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Expanded(
                                  child: CustomTextfield(
                                    label: 'Last Name',
                                    hint: 'Doe',
                                    prefixIcon: Icons.person,
                                    controller:
                                        authProvider.lastNameController,
                                    validator: authProvider.nameValidator,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            DropdownButtonFormField<String>(
                              initialValue: authProvider.selectedGender,
                              decoration: InputDecoration(
                                labelText: 'Gender',
                                prefixIcon: const Icon(Icons.wc),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                filled: true,
                                fillColor: Colors.grey.shade50,
                              ),
                              items: authProvider.genderOptions
                                  .map((g) => DropdownMenuItem(
                                        value: g,
                                        child: Text(g),
                                      ))
                                  .toList(),
                              onChanged: authProvider.setGender,
                            ),
                            SizedBox(height: 3.h),
                            ElevatedButton(
                              onPressed: authProvider.isLoading
                                  ? null
                                  : () => authProvider.signup(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorPalette.primary,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 2.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: authProvider.isLoading
                                  ? SizedBox(
                                      height: 7.w,
                                      width: 7.w,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                            SizedBox(height: 3.h),
                            Center(
                              child: GestureDetector(
                                onTap: () => Get.back(),
                                child: Text(
                                  'Back',
                                  style: TextStyle(
                                    color: const Color(0xFF516D7B),
                                    fontSize: 16.sp,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
