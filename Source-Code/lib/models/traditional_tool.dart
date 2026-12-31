import 'package:material_ui/material_ui.dart';

class TraditionalTool {
  const TraditionalTool({
    required this.id,
    required this.name,
    required this.category,
    required this.region,
    required this.description,
    required this.primaryUse,
    required this.materials,
    required this.users,
    required this.imageUrl,
    required this.icon,
    this.isPopular = false,
  });

  final String id;
  final String name;
  final String category;
  final String region;
  final String description;
  final String primaryUse;
  final String materials;
  final String users;
  final String imageUrl;
  final IconData icon;
  final bool isPopular;
}
