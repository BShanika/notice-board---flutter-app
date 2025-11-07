import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          buildSettingOption(Icons.person, "Profile Settings", () {}),
          buildSettingOption(Icons.palette, "Appearance", () {}),
          buildSettingOption(Icons.notifications, "Notifications", () {}),
          buildSettingOption(Icons.language, "Language", () {}),
          buildSettingOption(Icons.security, "Privacy & Security", () {}),
          buildSettingOption(Icons.help, "Help & Support", () {}),
        ],
      ),
    );
  }

  Widget buildSettingOption(IconData icon, String title, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
