import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/toolora_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TooloraCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      isDark ? AppColors.darkGreenSoft : AppColors.greenSoft,
                  child: Icon(
                    Icons.person_rounded,
                    size: 30,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Toolora Explorer', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        'Heritage Craft Enthusiast',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TooloraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About ${AppConstants.appName}',
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  'Version ${AppConstants.appVersion} • Discover Traditional Tools',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
