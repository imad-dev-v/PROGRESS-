import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'main_wrapper.dart';
import 'screens/notifications_screen.dart';
import 'screens/grades_screen.dart';
import 'screens/debts_screen.dart';
import 'screens/transcripts_screen.dart';
import 'screens/holidays_screen.dart';
import 'screens/scholarship_screen.dart';
import 'screens/timetable_screen.dart';
import 'screens/assessment_screen.dart';

void main() => runApp(const UniversityApp());

class UniversityApp extends StatelessWidget {
  const UniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3F66D4),
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/main': (context) => MainWrapper(),
        '/notifications': (context) => const NotificationsScreen(),
        '/grades': (context) => const GradesScreen(),
        '/debts': (context) => const DebtsScreen(),
        '/transcripts': (context) => const TranscriptsScreen(),
        '/holidays': (context) => const HolidaysScreen(),
        '/scholarship': (context) => const ScholarshipScreen(),
        '/timetable': (context) => const TimetableScreen(),
        '/assessment': (context) => const AssessmentScreen(),
      },
    );
  }
}