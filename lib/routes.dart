import 'package:bhushan_task/app/models/habit_model.dart';
import 'package:flutter/material.dart';

import 'app/screens/add_habit_page.dart';
import 'app/screens/home_page.dart';
import 'app/screens/onboarding_page.dart';
import 'app/screens/update_habit_page.dart';

class Routes {
  static Widget transitionBuilder(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    const begin = Offset(1.0, 0.0);
    const end = Offset.zero;
    const curve = Curves.ease;

    final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

    return SlideTransition(position: animation.drive(tween), child: child);
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Onboarding Habit
      case OnboardingPage.route:
        return PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) => OnboardingPage(), transitionsBuilder: transitionBuilder);

      // Home
      case HomePage.route:
        return MaterialPageRoute(builder: (_) => const HomePage());

      // Add Habit
      case AddHabitPage.route:
        return PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) => AddHabitPage(), transitionsBuilder: transitionBuilder);

      // Update Habit
      case UpdateHabitPage.route:
        final habit = settings.arguments as HabitEntry;
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => UpdateHabitPage(habitEntry: habit),
          transitionsBuilder: transitionBuilder,
        );

      // Unknown route
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
