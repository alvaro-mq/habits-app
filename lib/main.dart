import 'package:flutter/material.dart';
import 'package:habits_app/core/config/theme/app_theme.dart';
import 'package:habits_app/features/onboarding/presentation/pages/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitQuest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const WelcomePage(), // Apuntamos a la nueva página de bienvenida
    );
  }
}
