import 'package:flutter/material.dart';

/// Widget for displaying personal information section on the profile page.
///
/// Displays:
/// - Name and job title
/// - Contact information with appropriate icons
/// - Location
///
/// Note: In a production app, this data would typically come from a model or service
/// rather than being hardcoded in the widget.
class PersonalInfoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Decorated container with border and background color
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8), // Rounded corners
        color: Colors.lightBlue[50], // Light blue background
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Align text to the left
        children: [
          // Section header
          Text('Personal Information', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          
          // Name and position
          Text('Rajni Pawar', style: TextStyle(fontSize: 16)),
          Text('Graduate Research Assistant', style: TextStyle(fontSize: 16)),
          SizedBox(height: 10),
          
          // Contact details with icons
          // Phone number
          Row(
            children: [
              Icon(Icons.phone),
              SizedBox(width: 8),
              Text('+1(312) 863-9852'),
            ],
          ),
          // Email address
          Row(
            children: [
              Icon(Icons.email),
              SizedBox(width: 8),
              Text('rajnippawar20@gmail.com'),
            ],
          ),
          // Location
          Row(
            children: [
              Icon(Icons.home),
              SizedBox(width: 8),
              Text('Chicago, IL'),
            ],
          ),
        ],
      ),
    );
  }
}