import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/tool_item.dart';
import '../utils/collection_share_formatter.dart';

/// Opens a bottom sheet allowing users to preview and copy a shareable
/// traditional tool collection list.
void showShareCollectionSheet(
  BuildContext context, {
  required String collectionTitle,
  required List<ToolItem> tools,
}) {
  var useMarkdown = false;

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (context, setSheetState) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final formatted = useMarkdown
              ? CollectionShareFormatter.formatMarkdown(
                  collectionTitle: collectionTitle,
                  tools: tools,
                )
              : CollectionShareFormatter.formatPlainText(
                  collectionTitle: collectionTitle,
                  tools: tools,
                );

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.share_rounded, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Share "$collectionTitle"',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Copy this formatted list to share with fellow artisans or learners',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text('Plain Text'),
                        icon: Icon(Icons.notes_rounded, size: 16),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text('Markdown'),
                        icon: Icon(Icons.code_rounded, size: 16),
                      ),
                    ],
                    selected: {useMarkdown},
                    onSelectionChanged: (selection) {
                      setSheetState(() => useMarkdown = selection.first);
                    },
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 220),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest
                            .withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: scheme.outline),
                      ),
                      child: SingleChildScrollView(
                        child: SelectableText(
                          formatted,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontFamily: 'monospace',
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: formatted));
                        if (sheetContext.mounted) {
                          Navigator.of(sheetContext).pop();
                        }
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text('Collection copied to clipboard'),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: const Text('Copy to Clipboard'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
