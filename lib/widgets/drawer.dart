import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notice_board/Screens/Drawer_Pages/Contact_Us.dart';
import 'package:notice_board/Screens/Drawer_Pages/Help&Support.dart';
import 'package:notice_board/Screens/Drawer_Pages/Privacy_Policy.dart';
import 'package:notice_board/Screens/Drawer_Pages/Setting_Page.dart';
import 'package:notice_board/Screens/Drawer_Pages/Terms&Condition.dart';
import 'package:notice_board/Screens/Home_Page.dart';
import 'package:notice_board/Screens/Login_Page.dart';
import 'package:notice_board/constant/colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Future<String> _getIndexNumber(String? uid) async {
    if (uid == null) return 'N/A';
    try {
      DocumentSnapshot userDoc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      return userDoc.get('indexNo') ?? 'N/A';
    } catch (e) {
      print('Error fetching index number: $e');
      return 'N/A';
    }
  }

  @override
  Widget build(BuildContext context) {
    final User? currentUser = FirebaseAuth.instance.currentUser;
    final String? email = currentUser?.email;
    final String? uid = currentUser?.uid;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            accountName: FutureBuilder<String>(
              future: _getIndexNumber(uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Text(
                    'Loading...',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  );
                }
                return Text(
                  snapshot.data ?? 'Index: N/A',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                );
              },
            ),
            accountEmail: Text(
              email ?? 'guest@example.com',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontStyle: FontStyle.italic),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                size: 40,
                color: AppColors.primary.withOpacity(0.8),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.home,
                  text: 'Home',
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MyHome()),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.email,
                  text: 'Contact Us',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ContactUs()),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.settings,
                  text: 'Settings',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingPage()),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.lock,
                  text: 'Privacy Policy',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PrivacyPolicy()),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.help,
                  text: 'Help & Support',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HelpAndSupport()),
                  ),
                ),
                _buildDrawerItem(
                  icon: Icons.file_copy,
                  text: 'Terms & Conditions',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TermsCondition()),
                  ),
                ),
                const Divider(thickness: 1.5),
                _buildDrawerItem(
                  icon: Icons.logout,
                  text: 'Logout',
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MyLogin()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 26),
      title: Text(
        text,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      minLeadingWidth: 10,
    );
  }
}
