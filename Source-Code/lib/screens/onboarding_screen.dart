import 'package:flutter/material.dart';

import '../models/craft_category.dart';
import '../state/saved_collections_controller.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/tool_illustration.dart';

/// Multi-step onboarding flow introducing Toolora and letting users
/// select their traditional craft interests.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;
  final Set<CraftCategory> _draftInterests = <CraftCategory>{};

  static const int _totalPages = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_pageIndex < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _finish() {
    SavedCollectionsScope.maybeOf(context)?.setInterests(_draftInterests);
    widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toolora'),
        actions: [
          TextButton(
            onPressed: _finish,
            child: const Text('Skip'),
          ),
        ],
      ),
      body: ResponsiveContentFrame(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _pageIndex = index),
                children: [
                  _IntroSlide(
                    badge: 'Welcome to Toolora',
                    category: CraftCategory.woodworking,
                    title: 'Explore Traditional Tools & Living Craft',
                    description:
                        'Discover how generations of artisans shaped wood, stone, clay, fiber, and iron across world cultures—all available offline.',
                  ),
                  _IntroSlide(
                    badge: 'Learn & Compare',
                    category: CraftCategory.weaving,
                    title: 'Stories, Timelines, Safe Guides & Audio',
                    description:
                        'Trace historical tool evolution, hear regional pronunciations, follow step-by-step safety guides, and save tools into personal folders.',
                  ),
                  _InterestsSlide(
                    selectedInterests: _draftInterests,
                    onToggle: (category) {
                      setState(() {
                        if (_draftInterests.contains(category)) {
                          _draftInterests.remove(category);
                        } else {
                          _draftInterests.add(category);
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _totalPages,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _pageIndex == index ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _pageIndex == index
                              ? scheme.primary
                              : scheme.outline,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _nextPage,
                      icon: Icon(
                        _pageIndex < _totalPages - 1
                            ? Icons.arrow_forward_rounded
                            : Icons.explore_rounded,
                      ),
                      label: Text(
                        _pageIndex < _totalPages - 1
                            ? 'Next'
                            : 'Start Exploring',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroSlide extends StatelessWidget {
  const _IntroSlide({
    required this.badge,
    required this.category,
    required this.title,
    required this.description,
  });

  final String badge;
  final CraftCategory category;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ToolIllustration(
            category: category,
            height: 190,
            borderRadius: 20,
          ),
          const SizedBox(height: 24),
          HeritageBadge(
            label: badge,
            icon: Icons.auto_awesome_rounded,
            color: scheme.primary,
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _InterestsSlide extends StatelessWidget {
  const _InterestsSlide({
    required this.selectedInterests,
    required this.onToggle,
  });

  final Set<CraftCategory> selectedInterests;
  final ValueChanged<CraftCategory> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeritageBadge(
            label: 'Personalize Toolora',
            icon: Icons.interests_outlined,
            color: scheme.primary,
          ),
          const SizedBox(height: 12),
          Text(
            'Select Your Craft Interests',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Pick one or more traditional crafts to tailor your recommendations.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: CraftCategory.values.map((category) {
              final selected = selectedInterests.contains(category);
              final accent = category.accentColor;

              return FilterChip(
                avatar: Icon(
                  category.icon,
                  size: 18,
                  color: selected ? scheme.onPrimaryContainer : accent,
                ),
                label: Text('${category.label} · ${category.subtitle}'),
                selected: selected,
                showCheckmark: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                onSelected: (_) => onToggle(category),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
