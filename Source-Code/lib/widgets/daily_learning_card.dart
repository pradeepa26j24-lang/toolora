import 'package:flutter/material.dart';

import '../data/seed_daily_cards.dart';
import '../data/seed_tools.dart';
import '../models/tool_item.dart';
import '../screens/tool_detail_screen.dart';
import 'heritage_badge.dart';

/// Displays today's traditional tool learning card with an interesting fact
/// and short description, plus controls to browse other daily cards.
class DailyLearningCardWidget extends StatefulWidget {
  const DailyLearningCardWidget({super.key});

  @override
  State<DailyLearningCardWidget> createState() =>
      _DailyLearningCardWidgetState();
}

class _DailyLearningCardWidgetState extends State<DailyLearningCardWidget> {
  late int _cardIndex;

  @override
  void initState() {
    super.initState();
    _cardIndex = dailyCardIndexForDate(DateTime.now());
  }

  void _stepCard(int delta) {
    setState(() {
      _cardIndex =
          (_cardIndex + delta + kSeedDailyCards.length) % kSeedDailyCards.length;
    });
  }

  ToolItem _resolveTool(String toolId) {
    return kSeedTools.firstWhere(
      (t) => t.id == toolId,
      orElse: () => kSeedTools.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cardData = kSeedDailyCards[_cardIndex];
    final tool = _resolveTool(cardData.toolId);
    final accent = tool.category.accentColor;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                HeritageBadge(
                  label: 'Daily Learning Card',
                  icon: Icons.wb_sunny_outlined,
                  color: scheme.primary,
                ),
                const Spacer(),
                Text(
                  '${_cardIndex + 1}/${kSeedDailyCards.length}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                IconButton(
                  tooltip: 'Previous daily card',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _stepCard(-1),
                  icon: const Icon(Icons.chevron_left_rounded, size: 20),
                ),
                IconButton(
                  tooltip: 'Next daily card',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _stepCard(1),
                  icon: const Icon(Icons.chevron_right_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(tool.category.icon, color: accent, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tool.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${tool.category.label} · ${tool.region}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              cardData.shortDescription,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.tertiaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: scheme.tertiary.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 18,
                    color: scheme.tertiary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Interesting Fact: ${cardData.interestingFact}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ToolDetailScreen(tool: tool),
                    ),
                  );
                },
                icon: const Icon(Icons.menu_book_rounded, size: 17),
                label: const Text('Explore Tool'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
