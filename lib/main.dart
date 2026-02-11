import 'package:bhushan_task/app/bloc/habit_bloc/habit_bloc.dart';
import 'package:bhushan_task/app/bloc/habit_bloc/habit_event.dart';
import 'package:bhushan_task/app/utils/app_theme/app_theme.dart';
import 'package:bhushan_task/app/utils/constants/app_strings.dart';
import 'package:bhushan_task/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/screens/home_page.dart';
import 'app/screens/onboarding_page.dart';
import 'app/utils/local_database/app_preference.dart';
import 'app/utils/local_database/database_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreference.init();

  final bool isInstallingFirstTime = AppPreference.instance.getBool(AppStrings.showOnboardingPage);
  final bool isDarkTheme = AppPreference.instance.getBool(AppStrings.isDarkTheme, defaultValue: false);

  isDarkTheme ? AppTheme.setDark() : AppTheme.setLight();

  runApp(MyApp(initialRoute: isInstallingFirstTime ? OnboardingPage.route : HomePage.route));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HabitBloc()..add(HabitFetchEvent()),
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: AppTheme.themeMode,
        builder: (context, mode, _) {
          return MaterialApp(
            initialRoute: initialRoute,
            themeMode: mode,
            darkTheme: AppTheme.dark,
            onGenerateRoute: Routes.onGenerateRoute,
            title: 'Flutter Demo',
            theme: AppTheme.light,
          );
        },
      ),
    );
  }
}
