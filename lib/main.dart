import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:notice_board/Screens/Login_Page.dart';
import 'package:notice_board/Screens/Notification_service.dart';
import 'package:notice_board/Screens/Signup_Page.dart';
import 'package:notice_board/Screens/Home_Page.dart';
import 'package:notice_board/Screens/admin/Admin_Page.dart';
//import 'package:notice_board/api/firebase_api.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService.initialize();
  //await FirebaseApi().initNotifications();

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyLogin(),
    routes: {
      'Login_Page': (context) => MyLogin(),
      'Signup_Page': (context) => MySignup(),
      'Home_Page': (context) => MyHome(),
      'Admin_Page': (context) => MyAdmin(),
    },
  ));
}
