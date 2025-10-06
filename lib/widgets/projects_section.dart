import 'package:flutter/material.dart';
import 'project_item.dart';

/// Widget for displaying projects section on the profile page.
///
/// This widget demonstrates good practices by:
/// - Using a reusable component (ProjectItem) for each project
/// - Consistent styling with other sections
/// - Clear visual hierarchy with section title
///
/// In a production app, the projects would typically come from a data model
/// and be dynamically generated rather than hardcoded.
class ProjectsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Container styling
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8), // Rounded corners
        color: Colors.lightBlue[50], // Light blue background
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with icon
          Row(
            children: [
              Icon(Icons.build, size: 40), // Projects/build icon
              SizedBox(width: 10),
              Text('Projects', 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 10),
          
          // Project 1 - Using reusable ProjectItem widget
          ProjectItem(
            imagePath: 'assets/images/project1.png',
            title: 'DevPlate: Stylized Devanagari Script License Plate Conversion',
            description: 'Engineered a recognition system of license plate numbers featuring an Indian script and converting them into standard scripts using KNN algorithm, OpenCV, and EasyOCR with an accuracy of 85%.',
          ),
          SizedBox(height: 20),
          
          // Project 2
          ProjectItem(
            imagePath: 'assets/images/project2.png',
            title: 'Cracks and Fissures Detection Using Drone',
            description: 'Built and programmed a drone to identify cracks and capture images at construction sites, utilizing ultrasonic sensor, IR camera, and pressure sensor.',
          ),
          SizedBox(height: 20),
          
          // Project 3
          ProjectItem(
            imagePath: 'assets/images/project3.png',
            title: 'Room Automation',
            description: 'Automated working of electrical devices in a room considering the presence of humans for energy conservation using Arduino UNO and sensors.',
          ),
        ],
      ),
    );
  }
}