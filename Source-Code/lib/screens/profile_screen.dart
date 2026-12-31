import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../services/favorites_service.dart';
import '../services/user_profile_service.dart';
import '../theme/app_theme.dart';
import '../widgets/toolora_card.dart';
import 'about_toolora_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _showEditProfileDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (_) => const _EditProfileDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([
          UserProfileService.instance,
          FavoritesService.instance,
        ]),
        builder: (context, _) {
          final profile = UserProfileService.instance;
          final savedCount = FavoritesService.instance.favoriteIds.length;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              // User Information Card
              TooloraCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: isDark
                              ? AppColors.darkGreenSoft
                              : AppColors.greenSoft,
                          child: Text(
                            profile.initials,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.name,
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                profile.email,
                                style: theme.textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                profile.bio,
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBeige
                                  : AppColors.beige,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              '$savedCount Saved Tools',
                              style: theme.textTheme.labelLarge,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        FilledButton.tonalIcon(
                          key: const Key('profile_edit_button'),
                          onPressed: () => _showEditProfileDialog(context),
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: const Text('Edit Profile'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Account Settings',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              TooloraCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    SwitchListTile(
                      key: const Key('profile_dark_mode_switch'),
                      secondary: Icon(
                        Icons.dark_mode_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      title: const Text('Dark Mode'),
                      subtitle: const Text('Use dark espresso & sage theme'),
                      value: profile.themeMode == ThemeMode.dark,
                      onChanged: (value) {
                        profile.setThemeMode(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      key: const Key('profile_notifications_switch'),
                      secondary: Icon(
                        Icons.notifications_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      title: const Text('Tool Updates'),
                      subtitle: const Text('Heritage stories & new tools'),
                      value: profile.notificationsEnabled,
                      onChanged: profile.setNotificationsEnabled,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      key: const Key('profile_about_tile'),
                      leading: Icon(
                        Icons.info_outline_rounded,
                        color: theme.colorScheme.primary,
                      ),
                      title: const Text('About ${AppConstants.appName}'),
                      subtitle: const Text(
                        'Version ${AppConstants.appVersion} • Heritage & Purpose',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const AboutTooloraScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                key: const Key('profile_logout_button'),
                onPressed: () async {
                  await UserProfileService.instance.logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Logout'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog();

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    final profile = UserProfileService.instance;
    _nameController = TextEditingController(text: profile.name);
    _bioController = TextEditingController(text: profile.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('edit_profile_name_field'),
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Full Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('edit_profile_bio_field'),
            controller: _bioController,
            decoration: const InputDecoration(labelText: 'Bio'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('edit_profile_save_button'),
          onPressed: () {
            UserProfileService.instance.updateProfile(
              name: _nameController.text,
              bio: _bioController.text,
            );
            Navigator.of(context).pop();
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
