import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final String name;
  final String description;
  final IconData icon;
  final String status;
  final String technologies;
  final String githubUrl;

  const ProjectDetailsScreen({
    super.key,
    required this.name,
    required this.description,
    required this.icon,
    required this.status,
    required this.technologies,
    required this.githubUrl,
  });

  Future<void> _openGitHub() async {
    final uri = Uri.parse(githubUrl);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $githubUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),

                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.chipBackgroundDark
                        : AppColors.chipBackground,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(
                    icon,
                    size: 55,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.primaryLight
                        : AppColors.primary,
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                Text(
                  description,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 24),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.chipBackgroundDark
                        : AppColors.chipBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status == 'inDevelopment'
                        ? l10n.inDevelopment
                        : status == 'inProgress'
                        ? l10n.inProgress
                        : l10n.completed,
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.textPrimaryDark
                          : AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  l10n.technologies,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 14),

                Wrap(
                  alignment: WrapAlignment.center,
                  runAlignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: technologies.split(', ').map((technology) {
                    return Chip(
                      avatar: Icon(
                        Icons.code,
                        size: 16,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                      ),
                      label: Text(technology),
                    );
                  }).toList(),
                ),
                if (githubUrl.isNotEmpty) ...[
                  const SizedBox(height: 30),

                  ElevatedButton.icon(
                    onPressed: _openGitHub,
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('GitHub'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
