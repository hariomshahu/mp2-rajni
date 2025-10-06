import 'package:flutter/material.dart';
import '../widgets/profile_photo_section.dart';
import '../widgets/personal_info_section.dart';
import '../widgets/education_section.dart';
import '../widgets/projects_section.dart';

/// Main profile page screen that acts as a container for profile sections.
///
/// This screen follows a composition pattern where it:
/// 1. Sets up the scaffold with appropriate app bar
/// 2. Constrains the content to a maximum width for better readability
/// 3. Makes the content scrollable
/// 4. Composes the profile by including specialized section widgets
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Page'),
      ),
      body: Center(
        // Center the content on larger screens
        child: ConstrainedBox(
          // Set maximum width to prevent extreme stretching on large displays
          // Set minimum height to ensure proper spacing on smaller displays
          constraints: BoxConstraints(
            maxWidth: 1024,
            minHeight: 768,
          ),
          child: SingleChildScrollView(
            // Make the content scrollable
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section 1: Profile Photo
                  ProfilePhotoSection(),

                  SizedBox(height: 30),

                  // Section 2: Personal Information
                  PersonalInfoSection(),

                  SizedBox(height: 20),

                  // Section 3: Education
                  EducationSection(),

                  SizedBox(height: 20),

                  // Section 4: Projects
                  ProjectsSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}