import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class MyNotice extends StatefulWidget {
  const MyNotice({super.key});

  @override
  State<MyNotice> createState() => _MyNoticeState();
}

class _MyNoticeState extends State<MyNotice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Notice',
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
      ),
      drawer: const AppDrawer(), // Use the new drawer component
      body: Container(
        height: 150,
        color: AppColors.primary,
      ),
    );
  }
}
