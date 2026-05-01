import 'package:bazar_app/core/constant/app_color.dart';
import 'package:bazar_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // SharedPreferencesHelper.init() was called in main()
    final prefs = await SharedPreferences.getInstance();
    final isOnboarded = prefs.getBool('onboarded') ?? false;
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

    if (!isOnboarded) {
      Navigator.of(context).pushReplacementNamed(Routes.onboarding);
    } else if (isLoggedIn) {
      Navigator.of(context).pushReplacementNamed(Routes.home);
    } else {
      Navigator.of(context).pushReplacementNamed(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/Vector.png'),
                  const SizedBox(width: 12),
                  Image.asset('assets/images/Chapter.png'),
                ],
              ),
              Image.asset(width: 100, height: 100, 'assets/images/Vector2.png'),
            ],
          ),
        ),
      ),
    );
  }
}
