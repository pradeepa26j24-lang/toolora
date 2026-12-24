import 'package:flutter/material.dart';

import '../state/saved_collections_controller.dart';
import '../widgets/folder_picker_sheet.dart';
import '../widgets/recently_viewed_section.dart';
import '../widgets/share_collection_sheet.dart';
import '../widgets/tool_card.dart';
import 'tool_detail_screen.dart';

/// Saved collection screen for bookmarked tools and personal folders.
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  String? _selectedFolderId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final controller = SavedCollectionsScope.of(context);
    final folders = controller.folders;

    // Reset selection if a custom folder was deleted.
    if (_selectedFolderId != null &&
        folders.every((f) => f.id != _selectedFolderId)) {
      _selectedFolderId = null;
    }

    final savedTools = controller.toolsInFolder(_selectedFolderId);
    final selectedFolder = _selectedFolderId == null
        ? null
        : folders.where((f) => f.id == _selectedFolderId).firstOrNull;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved Collection',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Bookmark tools and organize them into personal folders',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            FilledButton.tonalIcon(
              onPressed: () async {
                final created =
                    await showCreateFolderDialog(context, controller);
                if (created != null && mounted) {
                  setState(() => _selectedFolderId = created.id);
                }
              },
              icon: const Icon(Icons.create_new_folder_outlined, size: 18),
              label: const Text('New Folder'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.outline),
          ),
          child: Row(
            children: [
              Icon(
                Icons.offline_pin_rounded,
                color: scheme.secondary,
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Offline Access Ready',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                    ),
                    Text(
                      '${controller.bookmarkedTools.length} saved tools & ${folders.length} folders cached locally for offline exploration.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSecondaryContainer.withValues(
                          alpha: 0.85,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (controller.recentlyViewedTools.isNotEmpty) ...[
          const RecentlyViewedSection(showClearAction: true),
          const SizedBox(height: 18),
        ],
        Text(
          'Personal Folders',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 82,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: folders.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              if (index == 0) {
                return _FolderChipCard(
                  name: 'All Saved',
                  count: controller.bookmarkedTools.length,
                  isSelected: _selectedFolderId == null,
                  onTap: () => setState(() => _selectedFolderId = null),
                );
              }
              final folder = folders[index - 1];
              return _FolderChipCard(
                name: folder.name,
                count: controller.toolsInFolder(folder.id).length,
                isSelected: _selectedFolderId == folder.id,
                onTap: () => setState(() => _selectedFolderId = folder.id),
                onDelete: folder.isDefault
                    ? null
                    : () => controller.deleteFolder(folder.id),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedFolder == null ? 'All Bookmarked Tools' : selectedFolder.name,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              children: [
                Text(
                  '${savedTools.length} ${savedTools.length == 1 ? 'tool' : 'tools'}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                if (savedTools.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'Share collection',
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      showShareCollectionSheet(
                        context,
                        collectionTitle:
                            selectedFolder?.name ?? 'All Bookmarked Tools',
                        tools: savedTools,
                      );
                    },
                    icon: const Icon(Icons.share_outlined, size: 18),
                  ),
                ],
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (savedTools.isEmpty)
          _EmptySavedState(
            folderName: selectedFolder?.name,
          )
        else
          ...savedTools.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ToolCard(
                    tool: tool,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ToolDetailScreen(tool: tool),
                        ),
                      );
                    },
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => showFolderPickerSheet(context, tool),
                      icon: const Icon(Icons.drive_file_move_outlined, size: 16),
                      label: const Text('Organize in Folders'),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _FolderChipCard extends StatelessWidget {
  const _FolderChipCard({
    required this.name,
    required this.count,
    required this.isSelected,
    required this.onTap,
    this.onDelete,
  });

  final String name;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 152,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? scheme.primaryContainer : theme.cardTheme.color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? scheme.primary : scheme.outline,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  isSelected ? Icons.folder_open_rounded : Icons.folder_outlined,
                  size: 18,
                  color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                const Spacer(),
                if (onDelete != null)
                  GestureDetector(
                    onTap: onDelete,
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '$count ${count == 1 ? 'item' : 'items'}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySavedState extends StatelessWidget {
  const _EmptySavedState({this.folderName});

  final String? folderName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              Icons.bookmark_border_rounded,
              size: 44,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              folderName == null
                  ? 'No saved tools yet'
                  : 'No tools in "$folderName"',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              folderName == null
                  ? 'Tap the bookmark icon on any traditional tool to save it here.'
                  : 'Open a saved tool and choose "Organize in Folders" to add it here.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
