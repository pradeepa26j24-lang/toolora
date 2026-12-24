import 'package:flutter/material.dart';

import '../models/tool_item.dart';
import '../state/saved_collections_controller.dart';

/// Opens a dialog to create a new personal folder and returns it if created.
Future<SavedFolder?> showCreateFolderDialog(
  BuildContext context,
  SavedCollectionsController controller,
) async {
  final textController = TextEditingController();
  final result = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('New Personal Folder'),
      content: TextField(
        controller: textController,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(
          hintText: 'e.g. Japanese Joinery, Hearth Tools',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (value) => Navigator.of(context).pop(value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(textController.text),
          child: const Text('Create'),
        ),
      ],
    ),
  );
  textController.dispose();

  if (result == null || result.trim().isEmpty) return null;
  return controller.createFolder(result);
}

/// Opens a bottom sheet to assign [tool] into one or more personal folders.
void showFolderPickerSheet(BuildContext context, ToolItem tool) {
  final controller = SavedCollectionsScope.maybeOf(context);
  if (controller == null) return;

  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      return AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final folders = controller.folders;
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Organize "${tool.name}"',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select personal folders for this tool',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 12),
                ...folders.map(
                  (folder) => CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: controller.isToolInFolder(folder.id, tool.id),
                    title: Text(folder.name),
                    subtitle: Text('${folder.toolIds.length} saved'),
                    secondary: const Icon(Icons.folder_outlined),
                    onChanged: (_) =>
                        controller.toggleToolInFolder(folder.id, tool.id),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final created =
                          await showCreateFolderDialog(context, controller);
                      if (created != null) {
                        controller.toggleToolInFolder(created.id, tool.id);
                      }
                    },
                    icon: const Icon(Icons.create_new_folder_outlined),
                    label: const Text('New Folder'),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
