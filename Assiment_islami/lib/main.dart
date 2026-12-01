import 'package:flutter/material.dart';
import 'package:quran_app_abbas/config/theme/theme_manager.dart';
import 'package:quran_app_abbas/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool onboardingSeen = await PrefsManager.isOnboardingSeen();
  runApp(Islami(onboardingSeen: onboardingSeen));
}

class Islami extends StatelessWidget {
  final bool onboardingSeen;

  const Islami({super.key, this.onboardingSeen = false});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.light,
      darkTheme: ThemeManager.dark,
      themeMode: ThemeMode.light,
      routes: RoutesManager.routes,
      initialRoute: onboardingSeen
          ? RoutesManager.mainLayout
          : RoutesManager.onboardingScreen,
    );
  }
}
