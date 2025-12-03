import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'video_call_screen.dart';
import 'call_no_answer_screen.dart';

class CallWaitingScreen extends StatefulWidget {
  static const routeName = '/call-waiting';

  @override
  State<CallWaitingScreen> createState() => _CallWaitingScreenState();
}

class _CallWaitingScreenState extends State<CallWaitingScreen> {
  late Timer _dotTimer;
  late Timer _callTimeout;
  int _dotCount = 0;
  int _callDuration = 0;

  @override
  void initState() {
    super.initState();
    _startDotAnimation();
    _startCallTimeout();
  }

  void _startDotAnimation() {
    _dotTimer = Timer.periodic(Duration(milliseconds: 500), (timer) {
      if (mounted) {
        setState(() {
          _dotCount = (_dotCount + 1) % 4;
        });
      }
    });
  }

  void _startCallTimeout() {
    // Simulate call ringing for 30 seconds before "no answer"
    _callTimeout = Timer(Duration(seconds: 30), () {
      if (mounted) {
        _dotTimer.cancel();
        Navigator.pushReplacementNamed(context, CallNoAnswerScreen.routeName);
      }
    });

    // Update call duration every second
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _callDuration++;
        });
      }
    });
  }

  @override
  void dispose() {
    _dotTimer.cancel();
    _callTimeout.cancel();
    super.dispose();
  }

  String _getDots() {
    switch (_dotCount) {
      case 0:
        return '';
      case 1:
        return '.';
      case 2:
        return '..';
      case 3:
        return '...';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A6B5C), Color(0xFF5A8B7C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top status bar area
              Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 40),
                    Text(
                      '12:30',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
              ),
              // Center content
              Column(
                children: [
                  // Ringing text with animated dots
                  Text(
                    'Ringing${_getDots()}',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 48),
                  // Doctor avatar
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 3,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 80,
                      backgroundColor: Colors.grey[300],
                      child: Icon(
                        Icons.person,
                        color: Colors.grey[600],
                        size: 80,
                      ),
                    ),
                  ),
                  SizedBox(height: 48),
                  // Doctor name and status card
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          // Doctor initials in circle
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFFFB5C5),
                            ),
                            child: Center(
                              child: Text(
                                'JP',
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                          // Doctor name with status icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Dr. Prem',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(width: 8),
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey[400],
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 10,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Jay',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Bottom controls
              Padding(
                padding: EdgeInsets.all(32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Mute/Video toggle
                    GestureDetector(
                      onTap: () {
                        // Toggle mute
                      },
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[700],
                        child: Icon(
                          Icons.videocam_off,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    // Microphone
                    GestureDetector(
                      onTap: () {
                        // Toggle mic
                      },
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[700],
                        child: Icon(
                          Icons.mic,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    // Speaker
                    GestureDetector(
                      onTap: () {
                        // Toggle speaker
                      },
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.volume_up,
                          color: Colors.grey[700],
                          size: 20,
                        ),
                      ),
                    ),
                    // End call
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CircleAvatar(
                        radius: 32,
                        backgroundColor: Colors.red[600],
                        child: Icon(
                          Icons.call_end,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
