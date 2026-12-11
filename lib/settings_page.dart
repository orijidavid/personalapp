
import 'package:flutter/material.dart';
import 'package:personalapp/services/theme_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),

          // Page introduction
          Text(
            'Personalize',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Manage your app preferences.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 28),

          // Appearance section
          Text(
            'APPEARANCE',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            elevation: 0,
            color: colors.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: AppThemeController.themeMode,
              builder: (context, currentMode, child) {
                final isDark = currentMode == ThemeMode.dark;

                return SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  secondary: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  title: const Text(
                    'Dark Mode',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    isDark
                        ? 'Dark appearance is enabled'
                        : 'Use a darker appearance',
                  ),
                  value: isDark,
                  activeThumbColor: colors.primary,
                  onChanged: AppThemeController.setDarkMode,
                );
              },
            ),
          ),

          const SizedBox(height: 28),

          // General section
          Text(
            'GENERAL',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            elevation: 0,
            color: colors.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  leading: Icon(
                    Icons.notifications_none_rounded,
                    color: colors.primary,
                  ),
                  title: const Text('Notifications'),
                  subtitle: const Text('Notification preferences'),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: colors.onSurfaceVariant,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Notification settings are not available yet.',
                        ),
                      ),
                    );
                  },
                ),

                Divider(
                  height: 1,
                  indent: 55,
                  endIndent: 16,
                  color: colors.outlineVariant,
                ),

                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  leading: Icon(
                    Icons.info_outline_rounded,
                    color: colors.primary,
                  ),
                  title: const Text('About'),
                  subtitle: const Text('App information'),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: colors.onSurfaceVariant,
                  ),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Personal App',
                      applicationVersion: '1.0.0',
                      applicationLegalese: 'Demo application',
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          Center(
            child: Text(
              'Personal App • Version 1.0.0',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
