import 'package:flutter/material.dart';

import '../data/seed_usage_guides.dart';
import '../models/tool_usage_guide.dart';
import '../widgets/heritage_badge.dart';

/// Interactive step-by-step guide for using traditional tools safely and correctly.
class UsageGuideScreen extends StatefulWidget {
  const UsageGuideScreen({
    super.key,
    this.initialToolId,
  });

  final String? initialToolId;

  @override
  State<UsageGuideScreen> createState() => _UsageGuideScreenState();
}

class _UsageGuideScreenState extends State<UsageGuideScreen> {
  late int _selectedGuideIndex;
  int _currentStepIndex = 0;
  final Set<String> _checkedSafetyItems = <String>{};

  @override
  void initState() {
    super.initState();
    final idx = widget.initialToolId == null
        ? 0
        : kSeedUsageGuides.indexWhere((g) => g.toolId == widget.initialToolId);
    _selectedGuideIndex = idx >= 0 ? idx : 0;
  }

  ToolUsageGuide get _guide => kSeedUsageGuides[_selectedGuideIndex];

  UsageGuideStep get _step => _guide.steps[_currentStepIndex];

  void _selectGuide(int index) {
    setState(() {
      _selectedGuideIndex = index;
      _currentStepIndex = 0;
    });
  }

  void _stepBy(int delta) {
    final maxIdx = _guide.steps.length - 1;
    setState(() {
      _currentStepIndex = (_currentStepIndex + delta).clamp(0, maxIdx);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final guide = _guide;
    final step = _step;
    final accent = guide.category.accentColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safe & Correct Use Guide'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Step-by-Step Craft Guides',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Follow safety checks and proper technique for each tool',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kSeedUsageGuides.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = kSeedUsageGuides[index];
                return ChoiceChip(
                  avatar: Icon(
                    item.category.icon,
                    size: 16,
                    color: _selectedGuideIndex == index
                        ? scheme.onSecondaryContainer
                        : item.category.accentColor,
                  ),
                  label: Text(item.toolName),
                  selected: _selectedGuideIndex == index,
                  onSelected: (_) => _selectGuide(index),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.health_and_safety_outlined,
                          size: 20, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Pre-Use Safety Checklist',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...guide.safetyChecklist.asMap().entries.map((entry) {
                    final key = '${guide.toolId}-${entry.key}';
                    final checked = _checkedSafetyItems.contains(key);
                    return CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: checked,
                      title: Text(
                        entry.value,
                        style: theme.textTheme.bodySmall?.copyWith(
                          decoration:
                              checked ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          if (value ?? false) {
                            _checkedSafetyItems.add(key);
                          } else {
                            _checkedSafetyItems.remove(key);
                          }
                        });
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accent.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    HeritageBadge(
                      label:
                          'Step ${_currentStepIndex + 1} of ${guide.steps.length}',
                      icon: Icons.format_list_numbered_rounded,
                      color: accent,
                    ),
                    const Spacer(),
                    Text(
                      guide.category.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (_currentStepIndex + 1) / guide.steps.length,
                  borderRadius: BorderRadius.circular(6),
                  color: accent,
                  backgroundColor: accent.withValues(alpha: 0.2),
                ),
                const SizedBox(height: 14),
                Text(
                  step.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  step.instruction,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.shield_outlined,
                          size: 18, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Safety Tip: ${step.safetyTip}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.errorContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          size: 18, color: scheme.error),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Avoid: ${step.commonMistake}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed:
                          _currentStepIndex > 0 ? () => _stepBy(-1) : null,
                      icon: const Icon(Icons.arrow_back_rounded, size: 17),
                      label: const Text('Previous'),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: _currentStepIndex < guide.steps.length - 1
                          ? () => _stepBy(1)
                          : null,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                      label: const Text('Next Step'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'All Steps',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          ...guide.steps.asMap().entries.map((entry) {
            final idx = entry.key;
            final s = entry.value;
            final isActive = idx == _currentStepIndex;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  selected: isActive,
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundColor: isActive
                        ? accent
                        : scheme.surfaceContainerHighest,
                    child: Text(
                      '${idx + 1}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isActive ? Colors.white : scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(
                    s.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onTap: () => setState(() => _currentStepIndex = idx),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.cleaning_services_outlined,
                      size: 20, color: scheme.secondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aftercare & Storage',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          guide.aftercareNote,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
