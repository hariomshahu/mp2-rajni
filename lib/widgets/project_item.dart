import 'package:flutter/material.dart';

/// A reusable widget for displaying individual project information.
///
/// This widget demonstrates good practices:
/// - Reusable component design with required parameters
/// - Null safety with required parameters
/// - Consistent styling for all project entries
/// - Proper text overflow handling with Expanded widget
///
/// Usage:
/// ```dart
/// ProjectItem(
///   imagePath: 'assets/images/project1.png',
///   title: 'Project Title',
///   description: 'Project description text...',
/// )
/// ```
class ProjectItem extends StatelessWidget {
  /// Path to the project image asset
  final String imagePath;
  
  /// Title of the project
  final String title;
  
  /// Description of the project
  final String description;

  /// Creates a project item widget.
  ///
  /// All parameters are required:
  /// - [imagePath] should be a valid asset path defined in pubspec.yaml
  /// - [title] will be displayed in bold font
  /// - [description] contains details about the project
  const ProjectItem({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title row with project icon
        Row(
          children: [
            // Project icon/image
            // Note: Make sure this asset exists in pubspec.yaml
            Image.asset(imagePath, height: 40),
            SizedBox(width: 10),
            // Expanded ensures the text doesn't overflow on small screens
            Expanded(
              child: Text(
                title, 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        // Project description
        Text(
          description,
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}