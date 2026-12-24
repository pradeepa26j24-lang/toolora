import '../models/tool_item.dart';

/// Formats a saved collection of traditional tools for sharing.
abstract final class CollectionShareFormatter {
  static String formatPlainText({
    required String collectionTitle,
    required List<ToolItem> tools,
  }) {
    final buffer = StringBuffer()
      ..writeln('Toolora Collection: $collectionTitle')
      ..writeln('${tools.length} ${tools.length == 1 ? 'tool' : 'tools'}')
      ..writeln('----------------------------------------');

    for (var i = 0; i < tools.length; i++) {
      final tool = tools[i];
      buffer
        ..writeln('${i + 1}. ${tool.name} (${tool.localName})')
        ..writeln('   Category: ${tool.category.label} | Origin: ${tool.region}')
        ..writeln('   Era: ${tool.era}')
        ..writeln('   Purpose: ${tool.purpose}');
      if (i < tools.length - 1) {
        buffer.writeln();
      }
    }

    buffer
      ..writeln('----------------------------------------')
      ..write('Shared from Toolora — Living archive of traditional craft');
    return buffer.toString();
  }

  static String formatMarkdown({
    required String collectionTitle,
    required List<ToolItem> tools,
  }) {
    final buffer = StringBuffer()
      ..writeln('# Toolora Collection: $collectionTitle')
      ..writeln()
      ..writeln(
        '*${tools.length} ${tools.length == 1 ? 'traditional tool' : 'traditional tools'}*',
      )
      ..writeln();

    for (final tool in tools) {
      buffer
        ..writeln('## ${tool.name} (${tool.localName})')
        ..writeln('- **Category:** ${tool.category.label}')
        ..writeln('- **Origin:** ${tool.region}')
        ..writeln('- **Era:** ${tool.era}')
        ..writeln('- **Purpose:** ${tool.purpose}')
        ..writeln();
    }

    buffer.write('_Shared from Toolora — Living archive of traditional craft_');
    return buffer.toString();
  }
}
