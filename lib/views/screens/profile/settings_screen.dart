import 'package:flutter/material.dart';
import 'package:loop/controllers/profile_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: ColorPalette.primary,
          title: const Text(
            "Settings",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Push Notifications'),
                  subtitle: Text(
                    profileProvider.notificationsEnabled
                        ? 'Enabled'
                        : 'Disabled',
                  ),
                  value: profileProvider.notificationsEnabled,
                  onChanged: profileProvider.toggleNotifications,
                ),
                const Divider(height: 8),
                _SettingsGroup(
                  label: 'Appearance',
                  children: [
                    _SettingTile(
                      icon: Icons.language,
                      title: 'Language',
                      subtitle: 'English',
                      onTap: () {},
                    ),
                    _SettingTile(
                      icon: Icons.dark_mode_outlined,
                      title: 'Theme',
                      subtitle: 'System default',
                      onTap: () {},
                    ),
                  ],
                ),
                const Divider(height: 8),
                _SettingsGroup(
                  label: 'Preferences',
                  children: [
                    _SettingSwitch(
                      icon: Icons.volume_up_outlined,
                      title: 'Sound Effects',
                      subtitle: 'Play sounds when collecting stamps',
                      value: true,
                      onChanged: (_) {},
                    ),
                    _SettingSwitch(
                      icon: Icons.vibration_outlined,
                      title: 'Vibration',
                      subtitle: 'Vibrate on stamp collect',
                      value: true,
                      onChanged: (_) {},
                    ),
                    _SettingSwitch(
                      icon: Icons.save_alt_outlined,
                      title: 'Data Saver',
                      subtitle: 'Lower quality images',
                      value: false,
                      onChanged: (_) {},
                    ),
                  ],
                ),
                const Divider(height: 8),
                _SettingsGroup(
                  label: 'Security',
                  children: [
                    _SettingSwitch(
                      icon: Icons.fingerprint,
                      title: 'Biometric Lock',
                      subtitle: 'Require fingerprint to open the app',
                      value: false,
                      onChanged: (_) {},
                    ),
                  ],
                ),
                const Divider(height: 8),
                _SettingsGroup(
                  label: 'About',
                  children: [
                    _SettingTile(
                      icon: Icons.info_outline,
                      title: 'Version',
                      subtitle: '1.0.0',
                      onTap: () {},
                    ),
                    _SettingTile(
                      icon: Icons.description_outlined,
                      title: 'Terms of Service',
                      subtitle: '',
                      onTap: () {},
                    ),
                    _SettingTile(
                      icon: Icons.shield_outlined,
                      title: 'Privacy Policy',
                      subtitle: '',
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final String label;
  final List<Widget> children;

  const _SettingsGroup({required this.label, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: ColorPalette.primary),
      title: Text(title),
      subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}

class _SettingSwitch extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingSwitch({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      secondary: Icon(icon, color: ColorPalette.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
    );
  }
}
