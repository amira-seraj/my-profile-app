import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'utils/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final savedLanguage = prefs.getString('languageCode') ?? 'en';
  final savedDarkMode = prefs.getBool('isDarkMode') ?? false;
  runApp(
    MyProfileApp(
      initialLocale: Locale(savedLanguage),
      initialDarkMode: savedDarkMode,
    ),
  );
}

class MyProfileApp extends StatefulWidget {
  final Locale initialLocale;
  final bool initialDarkMode;
  const MyProfileApp({
    super.key,
    required this.initialLocale,
    required this.initialDarkMode,
  });
  @override
  State<MyProfileApp> createState() => _MyProfileAppState();
}

class _MyProfileAppState extends State<MyProfileApp> {
  late Locale _locale;
  late bool _isDarkMode;
  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _isDarkMode = widget.initialDarkMode;
  }

  Future<void> _changeLanguage(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('languageCode', locale.languageCode);

    setState(() {
      _locale = locale;
    });
  }

  Future<void> _toggleDarkMode() async {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeAnimationDuration: Duration.zero,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: _locale,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: const [Locale('en'), Locale('ar')],

      home: SplashScreen(
        onLocaleChange: _changeLanguage,
        onThemeChange: _toggleDarkMode,
        isDarkMode: _isDarkMode,
      ),
    );
  }
}
