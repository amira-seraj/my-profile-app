class ProfileData {
  static const String name = 'Amira Seraj';

  static const String email = 'amira.seraj.91@gmail.com';

  static const String githubUrl = 'https://github.com/amira-seraj';

  static const String linkedInUrl =
      'https://www.linkedin.com/in/amira-seraj-5508011a4';

  static const List<String> skills = [
    'Flutter',
    'Dart',
    'Firebase',
    'REST API',
    'Git & GitHub',
    'Hive',
  ];

  static const List<Map<String, String>> projects = [
    {
      'name': 'Tadabbur',
      'icon': 'book',
      'status': 'inDevelopment',
      'technologies': 'Flutter, Dart, SharedPreferences',
      'githubUrl': '',
    },
    {
      'name': 'Firebase Practice',
      'icon': 'cloud',
      'status': 'completed',
      'technologies': 'Flutter, Dart, Firebase Auth, Cloud Firestore',
      'githubUrl': '',
    },
    {
      'name': 'My Profile App',
      'icon': 'person',
      'status': 'inProgress',
      'technologies': 'Flutter, Dart, SharedPreferences, URL Launcher',
      'githubUrl': '',
    },
  ];

  static const String imagePath = 'assets/images/profile.png';
}
