import '../models/traditional_tool.dart';

abstract final class ToolSearchService {
  static List<TraditionalTool> search(
    List<TraditionalTool> tools,
    String query,
  ) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return tools;
    }
    return tools.where((tool) {
      return tool.name.toLowerCase().contains(normalized) ||
          tool.category.toLowerCase().contains(normalized);
    }).toList(growable: false);
  }
}
