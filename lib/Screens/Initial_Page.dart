import 'package:flutter/material.dart';
import 'dart:async';

class InitPage extends StatefulWidget {
  @override
  _InitPageState createState() => _InitPageState();
}

class _InitPageState extends State<InitPage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, 'Login_Page');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'Assets/logo.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 60),
            const SizedBox(
              width: 150,
              child: LinearProgressIndicator(
                backgroundColor: Color.fromARGB(211, 192, 190, 190),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Loading...',
              style: TextStyle(
                fontSize: 20,
                color: Color.fromARGB(213, 126, 8, 8),
              ),
            ),
            const SizedBox(height: 300),
            const Text(
              'Sabaragamuwa University of Sri Lanka',
              style: TextStyle(
                fontSize: 18,
                color: Color.fromARGB(213, 126, 8, 8),
              ),
            ),
            /*GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, 'Admin_Page');
              },
              child: const Text(
                'Admin?',
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(213, 126, 8, 8),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}
