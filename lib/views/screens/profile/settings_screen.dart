import 'package:flutter/material.dart';
import 'package:loop/controllers/auth_controller.dart';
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
    final authProvider = context.read<AuthProvider>();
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Notifications'),
                  subtitle: Text(
                    profileProvider.notificationsEnabled
                        ? 'Enabled'
                        : 'Disabled',
                  ),
                  value: profileProvider.notificationsEnabled,
                  onChanged: profileProvider.toggleNotifications,
                ),
                const Spacer(),
                Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: authProvider.logout,
                      icon: const Icon(Icons.delete_forever),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        foregroundColor: Colors.white,
                      ),
                      label: const Text('Delete account'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
