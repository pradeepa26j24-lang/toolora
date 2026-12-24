import 'package:flutter/material.dart';

import '../data/seed_tools.dart';
import '../models/tool_item.dart';
import '../state/saved_collections_controller.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/tool_illustration.dart';
import 'tool_detail_screen.dart';

/// Side-by-side comparison screen for two or more traditional tools.
class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      SavedCollectionsScope.maybeOf(context)?.ensureCompareDefaults([
        kSeedTools[0].id,
        kSeedTools[3].id,
      ]);
    }
  }

  void _openAddToolSheet(
    BuildContext context,
    SavedCollectionsController controller,
  ) {
    final available = kSeedTools
        .where((tool) => !controller.isInCompare(tool.id))
        .toList();

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          itemCount: available.length,
          itemBuilder: (context, index) {
            final tool = available[index];
            final accent = tool.category.accentColor;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: accent.withValues(alpha: 0.14),
                child: Icon(tool.category.icon, color: accent, size: 20),
              ),
              title: Text(tool.name),
              subtitle: Text('${tool.category.label} · ${tool.region}'),
              trailing: const Icon(Icons.add_circle_outline_rounded),
              onTap: () {
                controller.toggleCompare(tool.id);
                Navigator.of(sheetContext).pop();
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final controller = SavedCollectionsScope.of(context);
    final tools = controller.compareTools;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Tools'),
        actions: [
          if (tools.length < 4)
            TextButton.icon(
              onPressed: () => _openAddToolSheet(context, controller),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Add Tool'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Side-by-Side Tool Comparison',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Compare two to four traditional tools across origin, era, materials, and craft use',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ...tools.map(
                (tool) => InputChip(
                  avatar: Icon(
                    tool.category.icon,
                    size: 16,
                    color: tool.category.accentColor,
                  ),
                  label: Text(tool.name),
                  onDeleted: tools.length > 1
                      ? () => controller.toggleCompare(tool.id)
                      : null,
                ),
              ),
              if (tools.length < 4)
                ActionChip(
                  avatar: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('Add Tool'),
                  onPressed: () => _openAddToolSheet(context, controller),
                ),
            ],
          ),
          const SizedBox(height: 16),
          if (tools.length < 2)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.compare_arrows_rounded,
                      size: 40,
                      color: scheme.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Select at least 2 tools to compare',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FilledButton.tonalIcon(
                      onPressed: () => _openAddToolSheet(context, controller),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add Tool to Compare'),
                    ),
                  ],
                ),
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: tools
                    .map(
                      (tool) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _CompareToolColumn(tool: tool),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}

class _CompareToolColumn extends StatelessWidget {
  const _CompareToolColumn({required this.tool});

  final ToolItem tool;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = tool.category.accentColor;

    return SizedBox(
      width: 248,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ToolDetailScreen(tool: tool),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ToolIllustration(
                      category: tool.category,
                      height: 92,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 10),
                    HeritageBadge(
                      label: tool.category.label,
                      icon: tool.category.icon,
                      color: accent,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tool.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      tool.localName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 22),
              _CompareRow(label: 'Region of Origin', value: tool.region),
              _CompareRow(label: 'Historical Era', value: tool.era),
              _CompareRow(label: 'Primary Purpose', value: tool.purpose),
              _CompareRow(
                label: 'Materials',
                value: tool.materials.join(', '),
              ),
              _CompareRow(
                label: 'Traditional Uses',
                value: tool.uses.map((u) => '• $u').join('\n'),
              ),
              _CompareRow(
                label: 'Cultural Significance',
                value: tool.culturalSignificance,
              ),
              if (tool.phoneticGuide.isNotEmpty)
                _CompareRow(
                  label: 'Pronunciation',
                  value: '/${tool.phoneticGuide}/ (${tool.languageOrigin})',
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
          ),
        ],
      ),
    );
  }
}
