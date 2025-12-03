import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentDetailScreen extends StatefulWidget {
  static const routeName = '/appointment-detail';

  @override
  _AppointmentDetailScreenState createState() =>
      _AppointmentDetailScreenState();
}

class _AppointmentDetailScreenState extends State<AppointmentDetailScreen> {
  Map<String, bool> expandedSections = {
    'Appointment Details': true,
    'Symptoms Details': false,
    'Coupons Details': false,
    'Booking Details': false,
    'Medical Report': false,
  };

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Text(
                'Appointment Details',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 16),
            // Doctor Card with Avatar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  children: [
                    // Avatar
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Image.asset(
                        args?['avatar'] as String? ??
                            'assets/images/doctor_avatar.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Icon(Icons.person, size: 50),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 16),
                    // Doctor Name
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Doctor name',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          ':',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          args?['name'] as String? ?? 'Dr. Prem',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            // Expandable Sections
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // Appointment Details Section
                  _ExpandableSection(
                    title: 'Appointment Details',
                    isExpanded: expandedSections['Appointment Details'] ?? false,
                    onTap: () {
                      setState(() {
                        expandedSections['Appointment Details'] =
                            !(expandedSections['Appointment Details'] ?? false);
                      });
                    },
                    children: [
                      _DetailRow('Appointment ID', 'APPL10247816'),
                      _DetailRow('Appointment type', 'Preaudio'),
                      _DetailRow('Appointment fee', '0 INR'),
                      _DetailRow('Duration', '1 min'),
                      _DetailRow('Appointment date', '19 Nov, 2024'),
                      _DetailRow('Appointment time', '01:51 PM'),
                      _DetailRow('Booking Status', 'Completed'),
                      _DetailRow('Routine status', 'Not assigned'),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Symptoms Details Section
                  _ExpandableSection(
                    title: 'Symptoms Details',
                    isExpanded: expandedSections['Symptoms Details'] ?? false,
                    onTap: () {
                      setState(() {
                        expandedSections['Symptoms Details'] =
                            !(expandedSections['Symptoms Details'] ?? false);
                      });
                    },
                    children: [
                      _DetailRow('Symptoms', 'Anxiety'),
                      _DetailRow('Description', 'N/A'),
                      _DetailRow('Severity', 'Moderate'),
                      _DetailRow('symptoms Duration', 'weeks'),
                      _DetailRow('sleep pattern', 'N/A'),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Coupons Details Section
                  _ExpandableSection(
                    title: 'Coupons Details',
                    isExpanded: expandedSections['Coupons Details'] ?? false,
                    onTap: () {
                      setState(() {
                        expandedSections['Coupons Details'] =
                            !(expandedSections['Coupons Details'] ?? false);
                      });
                    },
                    children: [
                      _DetailRow('Coupon Code', 'N/A'),
                      _DetailRow('Coupon Discount', 'N/A'),
                      _DetailRow('Discount amount', '0'),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Booking Details Section
                  _ExpandableSection(
                    title: 'Booking Details',
                    isExpanded: expandedSections['Booking Details'] ?? false,
                    onTap: () {
                      setState(() {
                        expandedSections['Booking Details'] =
                            !(expandedSections['Booking Details'] ?? false);
                      });
                    },
                    children: [
                      _DetailRow('Booked by', 'Patient'),
                      _DetailRow('Booking date', '19 Nov, 2024'),
                      _DetailRow('Booking time', '01:51 PM'),
                      _DetailRow('Payment date', '29 Jan, 2025'),
                      _DetailRow('Payment Time', '01:58 PM'),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Medical Report Section
                  _ExpandableSection(
                    title: 'Medical Report',
                    isExpanded: expandedSections['Medical Report'] ?? false,
                    onTap: () {
                      setState(() {
                        expandedSections['Medical Report'] =
                            !(expandedSections['Medical Report'] ?? false);
                      });
                    },
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF355E3B),
                            minimumSize: Size(double.infinity, 44),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Attach report',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ExpandableSection extends StatelessWidget {
  final String title;
  final bool isExpanded;
  final VoidCallback onTap;
  final List<Widget> children;

  const _ExpandableSection({
    required this.title,
    required this.isExpanded,
    required this.onTap,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.arrow_drop_up
                        : Icons.arrow_drop_down,
                    size: 24,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Column(
              children: [
                Divider(height: 1, color: Colors.grey[200]),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: children,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
