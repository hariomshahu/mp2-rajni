import 'package:flutter/material.dart';
import 'screens/profile_page.dart';

/// Root application widget that configures the MaterialApp.
/// 
/// This class handles app-wide configurations such as:
/// - Setting the home screen (ProfilePage)
/// - Removing the debug banner
/// - Theme data could be added here in the future
/// - Navigation routes could be defined here
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfilePage(),
      debugShowCheckedModeBanner: false,
      // Theme could be added here
      // Routes could be defined here
    );
  }
}