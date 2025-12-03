import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/select_concern_screen.dart';
import 'screens/home_screen.dart';
import 'screens/appointments_screen.dart';
import 'screens/appointment_detail_screen.dart';
import 'screens/incoming_call_screen.dart';
import 'screens/call_waiting_screen.dart';
import 'screens/video_call_screen.dart';
import 'screens/call_ended_screen.dart';

void main() {
  runApp(DoctorConsumerApp());
}

class DoctorConsumerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doctor / Consumer App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => SplashScreen(),
        SelectConcernScreen.routeName: (_) => SelectConcernScreen(),
        HomeScreen.routeName: (_) => HomeScreen(),
        AppointmentsScreen.routeName: (_) => AppointmentsScreen(),
        AppointmentDetailScreen.routeName: (_) => AppointmentDetailScreen(),
        IncomingCallScreen.routeName: (_) => IncomingCallScreen(),
        CallWaitingScreen.routeName: (_) => CallWaitingScreen(),
        VideoCallScreen.routeName: (_) => VideoCallScreen(),
        CallEndedScreen.routeName: (_) => CallEndedScreen(),
      },
    );
  }
}
