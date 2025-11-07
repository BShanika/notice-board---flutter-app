/*import 'package:flutter/material.dart';
import 'package:notice_board/Screens/Notification.dart';
import 'package:notice_board/Screens/notices/Exam_Notices.dart';
import 'package:notice_board/Screens/notices/Special%20_Events.dart';
import 'package:notice_board/Screens/notices/Hostal_Notices.dart';
import 'package:notice_board/Screens/notices/Lecturer_Notices.dart';
import 'package:notice_board/Screens/notices/Library_Notices.dart';
import 'package:notice_board/Screens/notices/Medical_Notices.dart';
import 'package:notice_board/Screens/notices/Sports_Notices.dart';
import 'package:notice_board/Screens/notices/Year_Registration.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final List<Map<String, dynamic>> noticeItems = [
    {'title': 'Exam', 'icon': Icons.assignment, 'color': AppColors.primary},
    {'title': 'Events', 'icon': Icons.event, 'color': Colors.green},
    {'title': 'Hostel', 'icon': Icons.home, 'color': Colors.orange},
    {'title': 'Lecturer', 'icon': Icons.person, 'color': Colors.purple},
    {'title': 'Library', 'icon': Icons.library_books, 'color': Colors.blue},
    {'title': 'Medical', 'icon': Icons.local_hospital, 'color': Colors.red},
    {'title': 'Sports', 'icon': Icons.sports, 'color': Colors.teal},
    {
      'title': 'Year Registration',
      'icon': Icons.app_registration,
      'color': Colors.brown
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(
                Icons.menu,
                color: Colors.white,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationScreen()),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Added welcome text section
            const Text(
              'Welcome to the Virtual Notice Board',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stay updated with important announcements, events and updates. '
              'Explore notices by category below or use the search feature to find specific information.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            // GridView remains the same
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: noticeItems.length,
                itemBuilder: (context, index) {
                  final item = noticeItems[index];
                  return InkWell(
                    onTap: () {
                      final String title = item['title'];
                      Widget screen;
                      switch (title) {
                        case 'Exam':
                          screen = const ExamNotices();
                          break;
                        case 'Events':
                          screen = const SpecialEvents();
                          break;
                        case 'Hostel':
                          screen = const HostalNotices();
                          break;
                        case 'Lecturer':
                          screen = const LecturerNotices();
                          break;
                        case 'Library':
                          screen = const LibraryNotices();
                          break;
                        case 'Medical':
                          screen = const MedicalNotices();
                          break;
                        case 'Sports':
                          screen = const SportsNotices();
                          break;
                        case 'Year Registration':
                          screen = const YearRegistration();
                          break;
                        default:
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('$title notices coming soon!')),
                          );
                          return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => screen),
                      );
                    },
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              item['icon'],
                              size: 40,
                              color: item['color'],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['title'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:notice_board/Screens/Notification.dart';
import 'package:notice_board/Screens/notices/Exam_Notices.dart';
import 'package:notice_board/Screens/notices/Special%20_Events.dart';
import 'package:notice_board/Screens/notices/Hostal_Notices.dart';
import 'package:notice_board/Screens/notices/Lecturer_Notices.dart';
import 'package:notice_board/Screens/notices/Library_Notices.dart';
import 'package:notice_board/Screens/notices/Medical_Notices.dart';
import 'package:notice_board/Screens/notices/Sports_Notices.dart';
import 'package:notice_board/Screens/notices/Year_Registration.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

// Global navigator key for navigation from background/terminated state
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notice Board',
      navigatorKey: navigatorKey,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MyHome(),
    );
  }
}

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final List<Map<String, dynamic>> noticeItems = [
    {'title': 'Exam', 'icon': Icons.assignment, 'color': AppColors.primary},
    {'title': 'Events', 'icon': Icons.event, 'color': Colors.green},
    {'title': 'Hostel', 'icon': Icons.home, 'color': Colors.orange},
    {'title': 'Lecturer', 'icon': Icons.person, 'color': Colors.purple},
    {'title': 'Library', 'icon': Icons.library_books, 'color': Colors.blue},
    {'title': 'Medical', 'icon': Icons.local_hospital, 'color': Colors.red},
    {'title': 'Sports', 'icon': Icons.sports, 'color': Colors.teal},
    {
      'title': 'Year Registration',
      'icon': Icons.app_registration,
      'color': Colors.brown
    },
  ];

  @override
  void initState() {
    super.initState();
    _setupFirebaseMessaging();
    _handleInitialMessage();
  }

  void _handleInitialMessage() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageNavigation(initialMessage);
    }
  }

  void _setupFirebaseMessaging() async {
    // Request notification permissions
    NotificationSettings settings =
        await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');

      // Token management
      FirebaseMessaging.instance.getToken().then((token) {
        if (token != null) {
          FirebaseDatabase.instance.ref('fcmTokens/$token').set(true);
        }
      });

      // Subscribe to all notice topics
      for (var category in noticeItems) {
        String topic = category['title'].toLowerCase().replaceAll(' ', '_');
        FirebaseMessaging.instance.subscribeToTopic(topic);
      }

      // Foreground message handling
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        _handleForegroundMessage(message);
      });

      // Background and opened message handling
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        _handleMessageNavigation(message);
      });
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(message.notification?.title ?? 'New Notice'),
        content: Text(
          message.notification?.body ?? 'A new notice has been posted',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _handleMessageNavigation(RemoteMessage message) {
    final category = message.data['category'];
    if (category != null) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) => _getScreenForCategory(category),
        ),
      );
    }
  }

  Widget _getScreenForCategory(String category) {
    switch (category) {
      case 'exam':
        return const ExamNotices();
      case 'events':
        return const SpecialEvents();
      case 'hostel':
        return const HostalNotices();
      case 'lecturer':
        return const LecturerNotices();
      case 'library':
        return const LibraryNotices();
      case 'medical':
        return const MedicalNotices();
      case 'sports':
        return const SportsNotices();
      case 'year_registration':
        return const YearRegistration();
      default:
        return const MyHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const NotificationScreen()),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to the Virtual Notice Board',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stay updated with important announcements, events and updates. '
              'Explore notices by category below or use the search feature to find specific information.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: noticeItems.length,
                itemBuilder: (context, index) {
                  final item = noticeItems[index];
                  return InkWell(
                    onTap: () => _navigateToNoticeCategory(item['title']),
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(item['icon'], size: 40, color: item['color']),
                            const SizedBox(height: 8),
                            Text(
                              item['title'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToNoticeCategory(String title) {
    switch (title) {
      case 'Exam':
        _pushScreen(const ExamNotices());
        break;
      case 'Events':
        _pushScreen(const SpecialEvents());
        break;
      case 'Hostel':
        _pushScreen(const HostalNotices());
        break;
      case 'Lecturer':
        _pushScreen(const LecturerNotices());
        break;
      case 'Library':
        _pushScreen(const LibraryNotices());
        break;
      case 'Medical':
        _pushScreen(const MedicalNotices());
        break;
      case 'Sports':
        _pushScreen(const SportsNotices());
        break;
      case 'Year Registration':
        _pushScreen(const YearRegistration());
        break;
    }
  }

  void _pushScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}
