import 'package:flutter/material.dart';
import 'package:loop/core/themes/color_palette.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  int? _expandedIndex;

  final _faqs = [
    ('How do I collect stamps?',
        'Visit any participating store and scan your QR code at checkout. Each eligible purchase earns you stamps on your stamp card.'),
    ('How many stamps do I need to redeem an offer?',
        'The number of stamps required varies by store and promotion. Check the stamp card details for the specific requirements.'),
    ('Can I transfer stamps to another account?',
        'Stamps are non-transferable and can only be used by the account that collected them.'),
    ('What happens when my stamp card is full?',
        'Once your stamp card is complete, you can redeem it for the associated reward. Go to the Redeem tab to generate your redemption QR code.'),
    ('How do I redeem my points?',
        'Go to the Redeem tab, enter the number of points you want to redeem, and a QR code will be generated for the cashier to scan.'),
    ('Can I get a refund for redeemed stamps?',
        'Redeemed stamps and points are final and cannot be refunded or reversed.'),
    ('Why is my QR code not working?',
        'QR codes expire after a short period. Try generating a new one from the Redeem tab. Make sure you have a stable internet connection.'),
    ('How do I update my profile information?',
        'Go to the Profile tab and tap the edit icon to update your name, phone number, and other details.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQ'),
        backgroundColor: ColorPalette.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final question = _faqs[index].$1;
          final answer = _faqs[index].$2;
          final isExpanded = _expandedIndex == index;
          return Column(
            children: [
              InkWell(
                onTap: () => setState(() {
                  _expandedIndex = isExpanded ? null : index;
                }),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          question,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: isExpanded
                                ? ColorPalette.primary
                                : Colors.black87,
                          ),
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    answer,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
