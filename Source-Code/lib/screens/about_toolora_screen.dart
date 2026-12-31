import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/toolora_card.dart';

class AboutTooloraScreen extends StatelessWidget {
  const AboutTooloraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About ${AppConstants.appName}'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          TooloraCard(
            backgroundColor: theme.colorScheme.primary,
            borderColor: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color:
                            theme.colorScheme.onPrimary.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.handyman_rounded,
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppConstants.appName,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                          Text(
                            'Discover Traditional Tools • v${AppConstants.appVersion}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onPrimary
                                  .withValues(alpha: 0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TooloraCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.flag_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Our Purpose',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Toolora is a living digital archive dedicated to documenting traditional Indian tools across agriculture, cooking, carpentry, blacksmithing, pottery, and everyday household life. It helps students, makers, and curious explorers understand how each instrument is crafted, who uses it, and the story behind its design.',
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TooloraCard(
            backgroundColor: isDark ? AppColors.darkBeige : AppColors.beige,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.spa_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Why Traditional Heritage Matters',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Traditional tools embody centuries of sustainable engineering—built from renewable timber, natural stone, clay, and hand-forged iron to last for generations. Preserving their history honors the artisans who shaped rural communities and inspires mindful, low-waste design for the future.',
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TooloraCard(
            backgroundColor:
                isDark ? AppColors.darkGreenSoft : AppColors.greenSoft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inside Toolora',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '• 6 heritage craft categories\n'
                  '• 22+ traditional Indian tools with materials, uses & facts\n'
                  '• Fullscreen photo gallery with zoom\n'
                  '• Offline favourites collection',
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
