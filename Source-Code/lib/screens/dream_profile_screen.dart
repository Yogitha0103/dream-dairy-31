import 'package:material_ui/material_ui.dart';

import '../models/user_account.dart';

class DreamProfileScreen extends StatelessWidget {
  const DreamProfileScreen({
    super.key,
    required this.user,
    required this.totalDreams,
    required this.lucidDreams,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLogout,
  });

  final UserAccount user;
  final int totalDreams;
  final int lucidDreams;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text('Profile', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Your private dream journal account and appearance preferences.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: scheme.primaryContainer,
                        child: Icon(
                          user.isGuest ? Icons.person_outline_rounded : Icons.nights_stay_rounded,
                          size: 30,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name, style: theme.textTheme.titleLarge),
                            const SizedBox(height: 2),
                            Text(user.email, style: theme.textTheme.bodyMedium),
                            const SizedBox(height: 6),
                            Text(
                              '$totalDreams dreams logged • $lucidDreams lucid',
                              style: theme.textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      value: isDarkMode,
                      onChanged: (_) => onToggleTheme(),
                      title: Text('Dark Mode', style: theme.textTheme.titleMedium),
                      subtitle: Text(
                        isDarkMode ? 'Soft twilight purple theme' : 'Pastel lavender & cream theme',
                        style: theme.textTheme.bodyMedium,
                      ),
                      secondary: Icon(
                        isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                        color: scheme.primary,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.lock_outline_rounded, color: scheme.primary),
                      title: Text('Private Storage', style: theme.textTheme.titleMedium),
                      subtitle: Text(
                        user.isGuest
                            ? 'Guest entries stay private to the guest session on this device'
                            : 'Your dreams are isolated and private to ${user.email}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onLogout,
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(user.isGuest ? 'Exit Guest & Sign In' : 'Log Out'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
