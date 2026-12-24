import 'package:flutter/material.dart';

import '../models/tool_item.dart';
import 'heritage_badge.dart';

/// Opens a heritage-styled modal preview sheet for [tool].
void showToolQuickPreview(BuildContext context, ToolItem tool) {
  final theme = Theme.of(context);
  final scheme = theme.colorScheme;
  final accent = tool.category.accentColor;

  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: theme.cardTheme.color,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                HeritageBadge(
                  label: tool.category.label,
                  icon: tool.category.icon,
                  color: accent,
                ),
                HeritageBadge(
                  label: tool.region,
                  icon: Icons.public_rounded,
                  color: scheme.secondary,
                ),
                HeritageBadge(
                  label: tool.era,
                  icon: Icons.history_edu_rounded,
                  color: scheme.tertiary,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              tool.name,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tool.localName,
              style: theme.textTheme.titleSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 12),
            HeritageBadge(
              label: 'Purpose: ${tool.purpose}',
              icon: Icons.build_circle_outlined,
              color: scheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              tool.summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 14),
            Text(
              'Cultural Significance',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              tool.culturalSignificance,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: tool.materials
                  .map(
                    (material) => Chip(
                      label: Text(material),
                      visualDensity: VisualDensity.compact,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      );
    },
  );
}
