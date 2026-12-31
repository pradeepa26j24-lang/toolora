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
    this.history =
        'Crafted and refined across generations of Indian rural guilds, this traditional tool embodies centuries of local ecological wisdom and hand-forged durability.',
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
  final String history;
  final bool isPopular;
}
