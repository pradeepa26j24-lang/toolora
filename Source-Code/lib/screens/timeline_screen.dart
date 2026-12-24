import 'package:flutter/material.dart';

import '../data/seed_timelines.dart';
import '../data/seed_tools.dart';
import '../models/tool_timeline.dart';
import '../widgets/heritage_badge.dart';
import 'tool_detail_screen.dart';

/// Interactive timeline screen showing the historical development of selected traditional tools.
class TimelineScreen extends StatefulWidget {
  const TimelineScreen({
    super.key,
    this.initialToolId,
  });

  final String? initialToolId;

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  late int _selectedToolIndex;
  int _selectedMilestoneIndex = 0;

  @override
  void initState() {
    super.initState();
    final idx = widget.initialToolId == null
        ? 0
        : kSeedTimelines.indexWhere((t) => t.toolId == widget.initialToolId);
    _selectedToolIndex = idx >= 0 ? idx : 0;
  }

  ToolEvolutionTimeline get _currentTimeline =>
      kSeedTimelines[_selectedToolIndex];

  ToolTimelineMilestone get _currentMilestone =>
      _currentTimeline.milestones[_selectedMilestoneIndex];

  void _selectTool(int index) {
    setState(() {
      _selectedToolIndex = index;
      _selectedMilestoneIndex = 0;
    });
  }

  void _stepMilestone(int delta) {
    final maxIndex = _currentTimeline.milestones.length - 1;
    final next = (_selectedMilestoneIndex + delta).clamp(0, maxIndex);
    setState(() => _selectedMilestoneIndex = next);
  }

  void _openToolPage() {
    final tool = kSeedTools
        .where((t) => t.id == _currentTimeline.toolId)
        .firstOrNull;
    if (tool == null) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ToolDetailScreen(tool: tool),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final timeline = _currentTimeline;
    final milestone = _currentMilestone;
    final accent = timeline.category.accentColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historical Timeline'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Evolution of Traditional Tools',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Select a tool and tap any era node to trace its craftsmanship',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kSeedTimelines.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = kSeedTimelines[index];
                return ChoiceChip(
                  avatar: Icon(
                    item.category.icon,
                    size: 16,
                    color: _selectedToolIndex == index
                        ? scheme.onSecondaryContainer
                        : item.category.accentColor,
                  ),
                  label: Text(item.toolName),
                  selected: _selectedToolIndex == index,
                  onSelected: (_) => _selectTool(index),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          _EraSpotlightCard(
            timeline: timeline,
            milestone: milestone,
            stepNumber: _selectedMilestoneIndex + 1,
            totalSteps: timeline.milestones.length,
            accent: accent,
            canGoPrevious: _selectedMilestoneIndex > 0,
            canGoNext:
                _selectedMilestoneIndex < timeline.milestones.length - 1,
            onPrevious: () => _stepMilestone(-1),
            onNext: () => _stepMilestone(1),
            onOpenTool: _openToolPage,
          ),
          const SizedBox(height: 20),
          Text(
            'Chronological Milestones (${timeline.spanLabel})',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ...timeline.milestones.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isSelected = index == _selectedMilestoneIndex;
            final isLast = index == timeline.milestones.length - 1;

            return _TimelineNodeRow(
              index: index,
              milestone: item,
              isSelected: isSelected,
              isLast: isLast,
              accent: accent,
              onTap: () => setState(() => _selectedMilestoneIndex = index),
            );
          }),
        ],
      ),
    );
  }
}

class _EraSpotlightCard extends StatelessWidget {
  const _EraSpotlightCard({
    required this.timeline,
    required this.milestone,
    required this.stepNumber,
    required this.totalSteps,
    required this.accent,
    required this.canGoPrevious,
    required this.canGoNext,
    required this.onPrevious,
    required this.onNext,
    required this.onOpenTool,
  });

  final ToolEvolutionTimeline timeline;
  final ToolTimelineMilestone milestone;
  final int stepNumber;
  final int totalSteps;
  final Color accent;
  final bool canGoPrevious;
  final bool canGoNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onOpenTool;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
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
                label: 'Stage $stepNumber of $totalSteps',
                icon: Icons.timeline_rounded,
                color: accent,
              ),
              const Spacer(),
              Text(
                milestone.eraLabel,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            milestone.title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            milestone.region,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            milestone.innovation,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 12),
          HeritageBadge(
            label: 'Materials: ${milestone.materialsShift}',
            icon: Icons.layers_outlined,
            color: scheme.secondary,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              IconButton.outlined(
                tooltip: 'Previous era',
                onPressed: canGoPrevious ? onPrevious : null,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                tooltip: 'Next era',
                onPressed: canGoNext ? onNext : null,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed: onOpenTool,
                icon: const Icon(Icons.menu_book_rounded, size: 17),
                label: const Text('View Tool Page'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineNodeRow extends StatelessWidget {
  const _TimelineNodeRow({
    required this.index,
    required this.milestone,
    required this.isSelected,
    required this.isLast,
    required this.accent,
    required this.onTap,
  });

  final int index;
  final ToolTimelineMilestone milestone;
  final bool isSelected;
  final bool isLast;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isSelected ? accent : theme.cardTheme.color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? accent : scheme.outline,
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${index + 1}',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSelected ? Colors.white : scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isSelected
                          ? accent.withValues(alpha: 0.6)
                          : scheme.outline,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? accent.withValues(alpha: 0.12)
                        : theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? accent : scheme.outline,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        milestone.eraLabel,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isSelected ? accent : scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        milestone.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        milestone.region,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
