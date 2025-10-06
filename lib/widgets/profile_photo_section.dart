import 'package:flutter/material.dart';

/// Widget representing the profile photo section of the profile page.
///
/// This widget:
/// - Centers the profile photo
/// - Adds a circular border around the photo
/// - Uses CircleAvatar to display the photo with proper cropping
class ProfilePhotoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      // Center the profile photo horizontally
      child: Container(
        // Add a decorative border around the photo
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(100), // Make container circular
        ),
        padding: EdgeInsets.all(8), // Add some padding between border and avatar
        child: CircleAvatar(
          radius: 80, // Set size of the avatar
          // Load image from assets folder
          // Note: Make sure this asset exists in pubspec.yaml
          backgroundImage: AssetImage('assets/images/MyPhoto.png'),
        ),
      ),
    );
  }
}