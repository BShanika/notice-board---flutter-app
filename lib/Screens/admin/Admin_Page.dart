import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/Screens/admin/Events_Admin.dart';
import 'package:notice_board/Screens/admin/Exam_Admin.dart';
import 'package:notice_board/Screens/admin/Hostel_Admin.dart';
import 'package:notice_board/Screens/admin/Lecturer_Admin.dart';
import 'package:notice_board/Screens/admin/Library_Admin.dart';
import 'package:notice_board/Screens/admin/Medical_Admin.dart';
import 'package:notice_board/Screens/admin/Sports_Admin.dart';
import 'package:notice_board/Screens/admin/YearRegi_Admin.dart';
import 'package:notice_board/constant/colors.dart';

class MyAdmin extends StatefulWidget {
  const MyAdmin({super.key});

  @override
  State<MyAdmin> createState() => _MyAdminState();
}

class _MyAdminState extends State<MyAdmin> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void _login() {
    if (_formKey.currentState!.validate()) {
      String email = _emailController.text.trim();
      String password = _passwordController.text.trim();

      Map<String, Widget> adminRoutes = {
        'examadmin@susl.com': ExamAdmin(),
        'eventsadmin@susl.com': EventsAdmin(),
        'hosteladmin@susl.com': HostelAdmin(),
        'lectureradmin@susl.com': LecturerAdmin(),
        'libraryadmin@susl.com': LibraryAdmin(),
        'medicaladmin@susl.com': MedicalAdmin(),
        'sportsadmin@susl.com': SportsAdmin(),
        'yearregiadmin@susl.com': YearRegiAdmin(),
      };

      Map<String, String> adminPasswords = {
        'examadmin@susl.com': 'exam@123',
        'eventsadmin@susl.com': 'events@123',
        'hosteladmin@susl.com': 'hostel@123',
        'lectureradmin@susl.com': 'lecturer@123',
        'libraryadmin@susl.com': 'library@123',
        'medicaladmin@susl.com': 'medical@123',
        'sportsadmin@susl.com': 'sports@123',
        'yearregiadmin@susl.com': 'yearregi@123',
      };

      // In your admin setup code (run once)
      Future<void> createAdminUser() async {
        try {
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: 'examadmin@susl.com',
            password: 'exam@123',
          );

          // Mark as admin in Firestore
          await FirebaseFirestore.instance
              .collection('admins')
              .doc('examadmin@susl.com')
              .set({
            'createdAt': FieldValue.serverTimestamp(),
            'role': 'exam_admin'
          });
        } catch (e) {
          print('Error creating admin user: $e');
        }
      }

      Future<void> adminLogin() async {
        try {
          UserCredential user =
              await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: _emailController.text,
            password: _passwordController.text,
          );

          // Verify admin status
          final doc = await FirebaseFirestore.instance
              .collection('admins')
              .doc(user.user!.email!)
              .get();

          if (!doc.exists) {
            await FirebaseAuth.instance.signOut();
            throw Exception('Not an admin');
          }

          // Proceed with admin operations
        } catch (e) {
          print('Admin login error: $e');
          // Handle error
        }
      }

      if (adminRoutes.containsKey(email) && adminPasswords[email] == password) {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => adminRoutes[email]!));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid email or password!'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150,
              //color: const Color.fromARGB(210, 207, 65, 65),
              color: AppColors.primary,
            ),
            Container(
              padding: const EdgeInsets.only(left: 20, top: 50, right: 20),
              child: const Center(
                child: Text(
                  'Virtual Notice Board',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Admin Sign in Page!',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        } else if (!RegExp(
                                r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}")
                            .hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        hintText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        } else if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 40),
                    const Center(
                      child: Text(
                        'By signing in, you agree with our Terms & Condition and Privacy Policy.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          backgroundColor: const Color.fromARGB(213, 126, 8, 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'SIGN IN',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
