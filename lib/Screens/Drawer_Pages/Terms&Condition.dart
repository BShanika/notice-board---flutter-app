import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class TermsCondition extends StatelessWidget {
  const TermsCondition({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Terms & Conditions',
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
            buildSection('Acceptance of Terms',
                'By using the Notice Board app, you agree to follow these terms and conditions. If you do not agree, please discontinue use.'),
            buildSection('User Responsibilities',
                'Users must provide accurate information. The app should be used only for its intended purpose. Spreading false information is prohibited.'),
            buildSection('Privacy & Data Protection',
                'We collect minimal user data for functionality. Your personal data will not be shared without consent.'),
            buildSection('Prohibited Activities',
                'Unauthorized access, hacking attempts, posting inappropriate or misleading content, and violating university policies are prohibited.'),
            buildSection('Limitation of Liability',
                'The app is provided "as is" without warranties. We are not responsible for data loss or service interruptions.'),
            buildSection('Changes to Terms',
                'These terms may be updated. Continued use of the app means acceptance of any changes.'),
          ],
        ),
      ),
    );
  }

  Widget buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
