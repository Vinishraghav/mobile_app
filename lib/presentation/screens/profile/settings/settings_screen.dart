import 'package:flutter/material.dart';
import '../../../widgets/common/custom_toast.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _offlineMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Enable dark theme'),
            value: _darkMode,
            onChanged: (value) {
              setState(() => _darkMode = value);
              CustomToast.show(
                context,
                'Dark mode ${value ? "enabled" : "disabled"}',
                ToastType.info,
              );
            },
          ),
          SwitchListTile(
            title: const Text('Notifications'),
            subtitle: const Text('Enable push notifications'),
            value: _notifications,
            onChanged: (value) => setState(() => _notifications = value),
          ),
          SwitchListTile(
            title: const Text('Offline Mode'),
            subtitle: const Text('Download content for offline access'),
            value: _offlineMode,
            onChanged: (value) => setState(() => _offlineMode = value),
          ),
          const Divider(),
          ListTile(
            title: const Text('Clear Cache'),
            leading: const Icon(Icons.cleaning_services),
            onTap: () {
              CustomToast.show(context, 'Cache cleared', ToastType.success);
            },
          ),
          ListTile(
            title: const Text('Logout'),
            leading: const Icon(Icons.logout),
            onTap: () {
              CustomToast.show(
                context,
                '🚧 Logout disabled in demo mode',
                ToastType.info,
              );
            },
          ),
        ],
      ),
    );
  }
}
