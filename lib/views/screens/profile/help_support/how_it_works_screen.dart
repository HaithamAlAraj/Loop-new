import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';

class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

  final _steps = const [
    _StepData(
      icon: Icons.store_outlined,
      title: 'Visit a Store',
      description:
          'Find participating stores near you. Each store offers its own stamp card with unique rewards.',
    ),
    _StepData(
      icon: Icons.qr_code_scanner_outlined,
      title: 'Scan Your Code',
      description:
          'At checkout, scan your personal QR code or let the cashier scan it to collect stamps on your purchase.',
    ),
    _StepData(
      icon: Icons.card_giftcard_outlined,
      title: 'Collect Stamps',
      description:
          'Each eligible purchase adds stamps to your card. Track your progress in the Home tab.',
    ),
    _StepData(
      icon: Icons.redeem_outlined,
      title: 'Redeem Rewards',
      description:
          'Once your stamp card is full, generate a redemption QR code from the Redeem tab and present it at the store.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('How It Works'),
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  ColorPalette.primary,
                  ColorPalette.primary.withValues(alpha: 0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Text(
                  'Welcome to Loop!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Collect stamps, earn rewards, and enjoy perks '
                  'at your favorite stores — all in one place.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ...List.generate(_steps.length, (index) {
            final step = _steps[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: ColorPalette.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(step.icon, color: ColorPalette.primary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: ColorPalette.primary,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Step ${index + 1}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              step.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          step.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _StepData {
  final IconData icon;
  final String title;
  final String description;

  const _StepData({
    required this.icon,
    required this.title,
    required this.description,
  });
}
