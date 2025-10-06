import 'package:flutter/material.dart';

/// Widget for displaying educational background information.
///
/// Features:
/// - Section title with an icon
/// - Multiple education entries with institution logos
/// - Details for each education entry (institution, degree, GPA)
///
/// Note: In a production app, this would typically use a list of education
/// objects that are mapped to widgets, rather than hardcoded entries.
class EducationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Container styling
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8), // Rounded corners
        color: Colors.white, // White background for this section
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with icon
          Row(
            children: [
              Icon(Icons.school, size: 40), // Education icon
              SizedBox(width: 10),
              Text('Education', 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 10),
          
          // First education entry - Masters degree
          Row(
            children: [
              // Institution logo
              // Note: Make sure this asset exists in pubspec.yaml
              Image.asset('assets/images/iit.png', height: 40),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Institution name
                  Text('Illinois Institute of Technology', 
                      style: TextStyle(fontSize: 16)),
                  // Degree information
                  Text(
                    'Master\nComputer Science',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // GPA
                  Text('3.66 GPA', style: TextStyle(fontSize: 16)),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          
          // Second education entry - Bachelor's degree
          Row(
            children: [
              // Institution logo
              // Note: Make sure this asset exists in pubspec.yaml
              Image.asset('assets/images/mumbai.png', height: 40),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Institution name
                  Text('University of Mumbai', 
                      style: TextStyle(fontSize: 16)),
                  // Degree information
                  Text(
                    'Bachelor of Engineering\nElectronics & Telecommunication Engineering',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  // CGPA
                  Text('9.07/10 CGPA', style: TextStyle(fontSize: 16)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}