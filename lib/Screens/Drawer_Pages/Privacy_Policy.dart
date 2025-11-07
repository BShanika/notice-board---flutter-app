import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Privacy Policy',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSection('Introduction',
                'Welcome to the Notice Board App. Your privacy is important to us.'),
            buildSection('Information We Collect',
                'We collect personal details, usage data, and device information.'),
            buildSection('How We Use Your Information',
                'We use your data to improve app functionality and ensure security.'),
            buildSection('Data Security',
                'We take security measures to protect your data.'),
            buildSection('Your Rights',
                'You have the right to access, update, or delete your data.'),
            buildSection('Contact Us',
                'For any inquiries, reach out to us at info@sab.ac.lk.'),
          ],
        ),
      ),
    );
  }

  Widget buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(content),
        const SizedBox(height: 8),
      ],
    );
  }
}
