import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaButton extends StatelessWidget {
  final IconData icon;
  final String url;
  const SocialMediaButton({super.key, required this.icon, required this.url});

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Unable to open link')));
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to open link')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = url.isNotEmpty;
    return SizedBox(
      width: 42,
      height: 42,
      child: Material(
        color: enabled ? Colors.grey.shade200 : Colors.grey.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.grey.shade300),
        ),
        child: InkWell(
          onTap: enabled ? () => _openLink(context, url) : null,
          borderRadius: BorderRadius.circular(10),
          child: Center(
            child: Icon(
              icon,
              size: 20,
              color: enabled ? Colors.grey.shade900 : Colors.grey.shade500,
            ),
          ),
        ),
      ),
    );
  }
}
