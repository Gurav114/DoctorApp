import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'call_ended_screen.dart';

class VideoCallScreen extends StatefulWidget {
  static const routeName = '/video-call';

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool micOn = true;
  bool camOn = true;
  int callDuration = 0;

  @override
  void initState() {
    super.initState();
    _updateTimer();
  }

  void _updateTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() => callDuration++);
        _updateTimer();
      }
    });
  }

  String _formatDuration() {
    int minutes = callDuration ~/ 60;
    int seconds = callDuration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Remote video area
            Positioned.fill(
              child: Container(
                color: Colors.black87,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 64,
                      backgroundColor: Colors.white24,
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 64,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Dr. Sarah Johnson',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _formatDuration(),
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Local preview
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                width: 100,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.white24,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.videocam,
                    color: Colors.white54,
                    size: 32,
                  ),
                ),
              ),
            ),

            // Controls
            Positioned(
              left: 0,
              right: 0,
              bottom: 32,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ControlButton(
                    icon: micOn ? Icons.mic : Icons.mic_off,
                    onTap: () => setState(() => micOn = !micOn),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      CallEndedScreen.routeName,
                    ),
                    child: CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.red,
                      child: Icon(
                        Icons.call_end,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  _ControlButton(
                    icon: camOn ? Icons.videocam : Icons.videocam_off,
                    onTap: () => setState(() => camOn = !camOn),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.white.withOpacity(0.2),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
