import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/select_concern_screen.dart';
import 'screens/home_screen.dart';
import 'screens/choose_consultation_screen.dart';
import 'screens/choose_date_screen.dart';
import 'screens/choose_time_screen.dart';
import 'screens/your_concern_screen.dart';
import 'screens/basic_info_screen.dart';
import 'screens/appointment_confirmed_screen.dart';
import 'screens/payment_success_screen.dart';
import 'screens/appointments_screen.dart';
import 'screens/appointment_detail_screen.dart';
import 'screens/incoming_call_screen.dart';
import 'screens/call_waiting_screen.dart';
import 'screens/video_call_screen.dart';
import 'screens/call_ended_screen.dart';
import 'screens/call_no_answer_screen.dart';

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
        ChooseConsultationScreen.routeName: (_) => ChooseConsultationScreen(),
        ChooseDateScreen.routeName: (_) => ChooseDateScreen(),
        ChooseTimeScreen.routeName: (_) => ChooseTimeScreen(),
        YourConcernScreen.routeName: (_) => YourConcernScreen(),
        BasicInfoScreen.routeName: (_) => BasicInfoScreen(),
        AppointmentConfirmedScreen.routeName: (_) => AppointmentConfirmedScreen(),
        PaymentSuccessScreen.routeName: (_) => PaymentSuccessScreen(),
        AppointmentsScreen.routeName: (_) => AppointmentsScreen(),
        AppointmentDetailScreen.routeName: (_) => AppointmentDetailScreen(),
        IncomingCallScreen.routeName: (_) => IncomingCallScreen(),
        CallWaitingScreen.routeName: (_) => CallWaitingScreen(),
        VideoCallScreen.routeName: (_) => VideoCallScreen(),
        CallEndedScreen.routeName: (_) => CallEndedScreen(),
        CallNoAnswerScreen.routeName: (_) => CallNoAnswerScreen(),
      },
    );
  }
}
