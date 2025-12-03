import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChooseConsultationScreen extends StatefulWidget {
  static const routeName = '/choose-consultation';

  @override
  _ChooseConsultationScreenState createState() =>
      _ChooseConsultationScreenState();
}

class _ChooseConsultationScreenState extends State<ChooseConsultationScreen> {
  String _selectedConsultation = 'video'; // 'phone', 'video', 'chat'

  final Map<String, dynamic> doctor = {
    'name': 'Dr. Prem',
    'specialty': 'Male-Female Infertility',
    'avatar': 'assets/images/doctor_avatar.png',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Header with decorative circles
          Stack(
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Positioned(
                top: -50,
                right: -50,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0xFF355E3B).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                bottom: -30,
                right: 20,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Color(0xFF355E3B).withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Title
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Choose Consultation',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Doctor Info
          Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(
                      doctor['avatar'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Icon(Icons.person, size: 30),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor['name'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          doctor['specialty'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Consultation Options
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: [
                // Phone Consultation
                ConsultationOption(
                  title: 'Phone Consultation',
                  price: '₹15/min',
                  duration: '(20min)',
                  isSelected: _selectedConsultation == 'phone',
                  onTap: () {
                    setState(() => _selectedConsultation = 'phone');
                  },
                ),
                SizedBox(height: 16),
                // Video Consultation
                ConsultationOption(
                  title: 'Video Consultation',
                  price: '₹35/min',
                  duration: '(30min)',
                  isSelected: _selectedConsultation == 'video',
                  onTap: () {
                    setState(() => _selectedConsultation = 'video');
                  },
                ),
                SizedBox(height: 16),
                // Chat Consultation
                ConsultationOption(
                  title: 'Chat Consultation',
                  price: '₹50',
                  duration: '(30 conversation texts)\nValid: 72 hours',
                  isSelected: _selectedConsultation == 'chat',
                  onTap: () {
                    setState(() => _selectedConsultation = 'chat');
                  },
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
          // Proceed Button
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                // Navigate to choose date screen
                Navigator.pushNamed(context, '/choose-date');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF355E3B),
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Proceed',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ConsultationOption extends StatelessWidget {
  final String title;
  final String price;
  final String duration;
  final bool isSelected;
  final VoidCallback onTap;

  const ConsultationOption({
    required this.title,
    required this.price,
    required this.duration,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Color(0xFF355E3B) : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      price,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      duration,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? Color(0xFF355E3B) : Colors.grey[300]!,
                      width: 2,
                    ),
                    shape: BoxShape.circle,
                    color: isSelected ? Color(0xFF355E3B) : Colors.transparent,
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 16,
                        )
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
