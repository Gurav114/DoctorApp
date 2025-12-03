import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'call_ended_screen.dart';
import 'floating_call_widget.dart';
import 'home_screen.dart';

class VideoCallScreen extends StatefulWidget {
  static const routeName = '/video-call';

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool micOn = true;
  bool camOn = true;
  bool speakerOn = true;
  bool isMinimized = false;
  int callDuration = 0;
  late Duration _callTimer;

  @override
  void initState() {
    super.initState();
    _callTimer = Duration(seconds: 3, minutes: 3); // Starting at 03:49 as shown
    _startCallTimer();
  }

  void _startCallTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _callTimer = Duration(
            seconds: _callTimer.inSeconds + 1,
          );
        });
        _startCallTimer();
      }
    });
  }

  String _formatDuration(Duration duration) {
    int minutes = duration.inMinutes;
    int seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    // If minimized, show home screen with floating call widget overlay
    if (isMinimized) {
      return Stack(
        children: [
          HomeScreen(),
          FloatingCallWidget(
            doctorName: 'Dr. Prem',
            callDuration: _callTimer,
            onExpand: () {
              setState(() => isMinimized = false);
            },
            onEndCall: () {
              Navigator.pushReplacementNamed(
                context,
                CallEndedScreen.routeName,
              );
            },
          ),
        ],
      );
    }

    return Scaffold(
      body: Container(
        color: Colors.black,
        child: SafeArea(
          child: Stack(
            children: [
              // Doctor's video feed (full background)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    image: DecorationImage(
                      image: AssetImage('assets/images/doctor_video_bg.png'),
                      fit: BoxFit.cover,
                      onError: (exception, stackTrace) {},
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.black.withOpacity(0.3),
                    ),
                  ),
                ),
              ),

              // Minimize button (top left)
              Positioned(
                top: 16,
                left: 16,
                child: GestureDetector(
                  onTap: () {
                    setState(() => isMinimized = true);
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[700]?.withOpacity(0.8),
                    ),
                    child: Icon(
                      Icons.minimize,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),

              // Call duration at top center
              Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    _formatDuration(_callTimer),
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              // Patient's local video (top right corner)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  width: 120,
                  height: 160,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white24,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Local video preview placeholder
                      Center(
                        child: Icon(
                          Icons.videocam,
                          color: Colors.white54,
                          size: 36,
                        ),
                      ),
                      // Patient info label
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Jay',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Doctor info card (bottom right)
              Positioned(
                bottom: 80,
                right: 16,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          color: Colors.grey[600],
                          size: 32,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Dr. Prem',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 2),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          'Online',
                          style: GoogleFonts.poppins(
                            fontSize: 8,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom control buttons
              Positioned(
                left: 0,
                right: 0,
                bottom: 20,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Camera toggle
                      GestureDetector(
                        onTap: () {
                          setState(() => camOn = !camOn);
                        },
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          child: Icon(
                            camOn
                                ? Icons.videocam
                                : Icons.videocam_off,
                            color: Colors.grey[800],
                            size: 24,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      // Microphone toggle
                      GestureDetector(
                        onTap: () {
                          setState(() => micOn = !micOn);
                        },
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.grey[700],
                          child: Icon(
                            micOn ? Icons.mic : Icons.mic_off,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      // Speaker toggle
                      GestureDetector(
                        onTap: () {
                          setState(() => speakerOn = !speakerOn);
                        },
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          child: Icon(
                            speakerOn
                                ? Icons.volume_up
                                : Icons.volume_off,
                            color: Colors.grey[800],
                            size: 24,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      // End call button
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            CallEndedScreen.routeName,
                          );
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
              ),

              // Doctor name label at bottom
              Positioned(
                bottom: 8,
                left: 16,
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[900]?.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Dr. Prem',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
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
