import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  final ValueChanged<Locale> onLocaleChange;
  final VoidCallback onThemeChange;
  final bool isDarkMode;

  const SplashScreen({
    super.key,
    required this.onLocaleChange,
    required this.onThemeChange,
    required this.isDarkMode,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            onLocaleChange: widget.onLocaleChange,
            onThemeChange: widget.onThemeChange,
            isDarkMode: widget.isDarkMode,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode
          ? AppColors.backgroundDark
          : AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/app_icon.png', width: 130, height: 130),
            const SizedBox(height: 24),
            Text(
              'My Profile App',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: widget.isDarkMode
                    ? AppColors.textPrimaryDark
                    : Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            CircularProgressIndicator(
              color: widget.isDarkMode ? AppColors.primaryLight : Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
