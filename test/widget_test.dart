import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/Screens/Login_Page.dart';
import 'package:notice_board/Screens/Home_Page.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build the Login Page and trigger a frame.
    await tester.pumpWidget(MaterialApp(
      home: MyLogin(),
    ));

    // Verify the Login Page is displayed by checking for relevant widgets.
    expect(
        find.text('Login'), findsOneWidget); // Assuming there's a 'Login' text
    expect(find.byType(TextField),
        findsNWidgets(2)); // Check for two text fields (username and password)

    // Now simulate typing into the username and password fields.
    await tester.enterText(
        find.byType(TextField).at(0), 'testuser'); // Username
    await tester.enterText(
        find.byType(TextField).at(1), 'password123'); // Password

    // Tap the login button (assuming it's raised button with text 'Login').
    await tester.tap(find.text('Login'));
    await tester.pump();

    // Assuming successful login takes you to the Home page, verify that HomePage is displayed.
    expect(find.byType(MyHome), findsOneWidget);
  });
}
