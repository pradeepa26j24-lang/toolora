import 'package:material_ui/material_ui.dart';

class ToolCategory {
  const ToolCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
  });

  final String id;
  final String name;
  final String description;
  final IconData icon;
}
