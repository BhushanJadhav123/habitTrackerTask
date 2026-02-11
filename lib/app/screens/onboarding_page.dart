import 'package:bhushan_task/app/screens/home_page.dart';
import 'package:flutter/material.dart';

import '../utils/constants/app_strings.dart';
import '../utils/local_database/app_preference.dart';

class OnboardingPage extends StatelessWidget {
  static const route = "/onboardingPage";
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF5B86E5), Color(0xFF36D1DC)]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 40),

                // 🌱 Illustration / Icon
                Column(
                  children: const [
                    Icon(Icons.track_changes_rounded, size: 120, color: Colors.white),
                    SizedBox(height: 24),

                    Text(
                      'Smart Habit Tracker',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    SizedBox(height: 12),

                    Text(
                      'Build better habits, stay consistent, and\ntrack your progress effortlessly.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.white70, height: 1.5),
                    ),
                  ],
                ),

                // Get Started Button
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () async {
                        await AppPreference.instance.setBool(AppStrings.showOnboardingPage, false);
                        Navigator.pushReplacementNamed(context, HomePage.route);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF5B86E5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 4,
                      ),
                      child: const Text('Get Started', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
