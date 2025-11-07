import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class HelpAndSupport extends StatelessWidget {
  const HelpAndSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Help & Support',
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
            buildSection('Frequently Asked Questions', ''),
            buildQuestionAnswer('How do I log in to the app?',
                'Enter your index number and password. If you forget your password, reset it via the "Forgot Password" option.'),
            buildQuestionAnswer('Why am I not receiving notifications?',
                'Ensure notifications are enabled in your device and app settings.'),
            buildQuestionAnswer('How do I update my profile details?',
                'Navigate to the "Profile" section and edit your details.'),
            const Divider(),
            buildSection('Contact Support',
                'If you need further assistance, contact us:'),
            buildContactDetail('📧 Email', 'support@noticeboard.com'),
            buildContactDetail('📞 Phone', '+94 77 123 4567'),
            buildContactDetail('🌍 Website', 'www.noticeboard.com'),
            const Divider(),
            buildSection('Submit Feedback',
                'Have a suggestion or facing an issue? Let us know!'),
            ElevatedButton(
              onPressed: () {
                // Open email or feedback form
              },
              child: const Text('Submit Feedback'),
            ),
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
        if (content.isNotEmpty) Text(content),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget buildQuestionAnswer(String question, String answer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Q: $question',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(answer),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget buildContactDetail(String type, String detail) {
    return Row(
      children: [
        Text(
          type,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        Text(detail),
      ],
    );
  }
}
