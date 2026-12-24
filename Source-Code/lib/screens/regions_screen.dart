import 'package:flutter/material.dart';

import '../data/seed_tools.dart';
import '../models/tool_item.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/tool_card.dart';
import 'tool_detail_screen.dart';

/// Cultural & geographic regions explorer grouping traditional tools by origin.
class RegionsScreen extends StatefulWidget {
  const RegionsScreen({super.key});

  @override
  State<RegionsScreen> createState() => _RegionsScreenState();
}

class _RegionsScreenState extends State<RegionsScreen> {
  String? _selectedRegion;

  late final List<String> _regions =
      (kSeedTools.map((t) => t.region).toSet().toList()..sort());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final List<ToolItem> visibleTools = _selectedRegion == null
        ? kSeedTools
        : kSeedTools.where((t) => t.region == _selectedRegion).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Text(
          'Cultural Regions',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Explore traditional toolmaking heritage across world regions',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: const Text('All Regions'),
              selected: _selectedRegion == null,
              onSelected: (_) => setState(() => _selectedRegion = null),
            ),
            ..._regions.map((region) {
              final count = kSeedTools.where((t) => t.region == region).length;
              return FilterChip(
                avatar: Icon(
                  Icons.public_rounded,
                  size: 16,
                  color: _selectedRegion == region
                      ? scheme.onSecondaryContainer
                      : scheme.secondary,
                ),
                label: Text('$region ($count)'),
                selected: _selectedRegion == region,
                onSelected: (selected) {
                  setState(() => _selectedRegion = selected ? region : null);
                },
              );
            }),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            HeritageBadge(
              label: _selectedRegion ?? 'All Heritage Origins',
              icon: Icons.public_rounded,
              color: scheme.secondary,
            ),
            Text(
              '${visibleTools.length} ${visibleTools.length == 1 ? 'tool' : 'tools'}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...visibleTools.map(
          (tool) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ToolCard(
              tool: tool,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ToolDetailScreen(tool: tool),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
