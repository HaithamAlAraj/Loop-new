import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:loop/views/screens/profile/help_support/contact_us_screen.dart';
import 'package:loop/views/screens/profile/help_support/faq_screen.dart';
import 'package:loop/views/screens/profile/help_support/how_it_works_screen.dart';
import 'package:loop/views/screens/profile/help_support/report_problem_screen.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _SupportTile(
            icon: Icons.help_outline,
            title: 'FAQ',
            subtitle: 'Common questions and answers',
            onTap: () => Get.to(() => const FaqScreen()),
          ),
          _SupportTile(
            icon: Icons.email_outlined,
            title: 'Contact Us',
            subtitle: 'Get in touch with our team',
            onTap: () => Get.to(() => const ContactUsScreen()),
          ),
          _SupportTile(
            icon: Icons.report_problem_outlined,
            title: 'Report a Problem',
            subtitle: 'Let us know what went wrong',
            onTap: () => Get.to(() => const ReportProblemScreen()),
          ),
          _SupportTile(
            icon: Icons.explore_outlined,
            title: 'How It Works',
            subtitle: 'Learn how to use the app',
            onTap: () => Get.to(() => const HowItWorksScreen()),
          ),
          const Divider(height: 32),
          _SupportTile(
            icon: Icons.star_outline,
            title: 'Rate the App',
            subtitle: 'Love Loop? Leave a review!',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SupportTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SupportTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: ColorPalette.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: ColorPalette.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}
