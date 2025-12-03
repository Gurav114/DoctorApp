import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'appointment_detail_screen.dart';

class AppointmentsScreen extends StatelessWidget {
  static const routeName = '/appointments';

  final List<Map<String, String>> appointments = [
    {
      'name': 'Dr. Sarah Johnson',
      'date': 'Dec 5, 2:30 PM',
      'type': 'Video Consultation',
      'status': 'Upcoming'
    },
    {
      'name': 'Dr. Michael Chen',
      'date': 'Dec 7, 10:00 AM',
      'type': 'In-person',
      'status': 'Upcoming'
    },
    {
      'name': 'Dr. Emily Williams',
      'date': 'Dec 10, 3:45 PM',
      'type': 'Video Consultation',
      'status': 'Upcoming'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8F6),
      appBar: AppBar(
        title: Text(
          'My Appointments',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final apt = appointments[index];
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Color(0xFF355E3B),
                  child: Text(
                    apt['name']![0],
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  apt['name']!,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(apt['date']!),
                    Text(apt['type']!),
                  ],
                ),
                trailing: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFF355E3B).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    apt['status']!,
                    style: TextStyle(
                      color: Color(0xFF355E3B),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                onTap: () => Navigator.pushNamed(
                  context,
                  AppointmentDetailScreen.routeName,
                  arguments: apt,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
