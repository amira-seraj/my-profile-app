import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_colors.dart';
import '../data/profile_data.dart';
import '../l10n/app_localizations.dart';
import 'project_details_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<Locale> onLocaleChange;
  final VoidCallback onThemeChange;
  final bool isDarkMode;
  const HomeScreen({
    super.key,
    required this.onLocaleChange,
    required this.onThemeChange,
    required this.isDarkMode,
  });

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: 'Change Language',
            onPressed: () {
              final currentLocale = Localizations.localeOf(context);

              onLocaleChange(
                currentLocale.languageCode == 'en'
                    ? const Locale('ar')
                    : const Locale('en'),
              );
            },
          ),

          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            tooltip: isDarkMode ? 'Light Mode' : 'Dark Mode',
            onPressed: onThemeChange,
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width > 600 ? 40 : 24,
            vertical: 24,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              // Profile Image
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryLight, width: 3),
                ),
                child: CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage(ProfileData.imagePath),
                ),
              ),

              const SizedBox(height: 20),

              // Name
              Text(
                l10n.profileName,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              // Job Title
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.chipBackgroundDark
                      : AppColors.chipBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  l10n.flutterDeveloper,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color.fromARGB(255, 233, 224, 251)
                        : AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // About Me
              Text(
                l10n.aboutMe,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.surfaceDark
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: Theme.of(context).brightness == Brightness.dark
                            ? 0.20
                            : 0.06,
                      ),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  l10n.aboutMeDescription,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.7,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondary,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Text(
                l10n.technicalSkills,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ProfileData.skills.map((skill) {
                  return Chip(
                    avatar: Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primaryLight
                          : AppColors.primary,
                    ),
                    label: Text(skill),
                  );
                }).toList(),
              ),

              const SizedBox(height: 35),

              Text(
                l10n.myProjects,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              //Spread Operator ( ... )
              ...ProfileData.projects.map((project) {
                final IconData projectIcon;

                switch (project['icon']) {
                  case 'book':
                    projectIcon = Icons.menu_book;
                    break;
                  case 'cloud':
                    projectIcon = Icons.cloud;
                    break;
                  case 'person':
                    projectIcon = Icons.person;
                    break;
                  default:
                    projectIcon = Icons.folder;
                }

                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.chipBackgroundDark
                            : AppColors.chipBackground,

                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        projectIcon,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                        size: 28,
                      ),
                    ),
                    title: Text(
                      project['name'] == 'Tadabbur'
                          ? l10n.tadabbur
                          : project['name'] == 'Firebase Practice'
                          ? l10n.firebasePractice
                          : l10n.myProfileApp,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        project['name'] == 'Tadabbur'
                            ? l10n.tadabburDescription
                            : project['name'] == 'Firebase Practice'
                            ? l10n.firebaseDescription
                            : l10n.myProfileDescription,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primaryLight
                          : AppColors.primary,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProjectDetailsScreen(
                            name: project['name'] == 'Tadabbur'
                                ? l10n.tadabbur
                                : project['name'] == 'Firebase Practice'
                                ? l10n.firebasePractice
                                : l10n.myProfileApp,

                            description: project['name'] == 'Tadabbur'
                                ? l10n.tadabburDescription
                                : project['name'] == 'Firebase Practice'
                                ? l10n.firebaseDescription
                                : l10n.myProfileDescription,
                            icon: projectIcon,
                            status: project['status']!,
                            technologies: project['technologies']!,
                            githubUrl: project['githubUrl']!,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),

              const SizedBox(height: 35),

              Text(
                l10n.contact,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.chipBackgroundDark
                              : AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.email,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                        ),
                      ),
                      title: Text(l10n.email),
                      subtitle: Text(ProfileData.email),
                      onTap: () {
                        _openLink('mailto:${ProfileData.email}');
                      },
                    ),

                    const Divider(height: 1, indent: 16, endIndent: 16),

                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.chipBackgroundDark
                              : AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.code,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                        ),
                      ),
                      title: const Text('GitHub'),
                      subtitle: Text(ProfileData.githubUrl),
                      onTap: () {
                        _openLink(ProfileData.githubUrl);
                      },
                    ),

                    const Divider(height: 1, indent: 16, endIndent: 16),

                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.chipBackgroundDark
                              : AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.work,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                        ),
                      ),
                      title: const Text('LinkedIn'),
                      subtitle: Text(ProfileData.linkedInUrl),
                      onTap: () {
                        _openLink(ProfileData.linkedInUrl);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
