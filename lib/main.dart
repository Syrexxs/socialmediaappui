import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Make sure this import is present
import 'package:socmed_app/core/theme/app_colors.dart'; // Adjust import if needed
import 'package:socmed_app/features/screen/main_screen.dart';
import 'package:socmed_app/features/feed/post_provider.dart';// Adjust import if needed

void main() {
  // 3. Wrap your app in a ChangeNotifierProvider
  runApp(
    ChangeNotifierProvider( // <-- FIX: Corrected the typo here
      create: (context) => PostProvider(),
      child: const SocialMediaApp(),
    ),
  );
}

class SocialMediaApp extends StatelessWidget {
  const SocialMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zibai Social Media',
      debugShowCheckedModeBanner: false, // Hides the debug banner
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.lightBackground,
        primaryColor: AppColors.lightAccent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.lightPrimaryText),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.lightBackground,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: AppColors.lightPrimaryText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: AppColors.lightPrimaryText),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.lightAccent, brightness: Brightness.light),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.darkBackground,
        primaryColor: AppColors.darkAccent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.darkPrimaryText),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBackground,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: AppColors.darkPrimaryText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: AppColors.darkPrimaryText),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.darkAccent, brightness: Brightness.dark),
      ),
      themeMode: ThemeMode.system, // Automatically adapt to system theme
      home: const MainScreen(),
    );
  }
}
