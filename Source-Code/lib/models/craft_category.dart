import 'package:flutter/material.dart';

import '../theme/heritage_colors.dart';

/// Traditional craft categories featured on the Toolora home screen.
enum CraftCategory {
  farming(
    id: 'farming',
    label: 'Farming',
    subtitle: 'Harvest & soil',
    icon: Icons.agriculture_rounded,
    accentColor: HeritageColors.farmingGreen,
  ),
  cooking(
    id: 'cooking',
    label: 'Cooking',
    subtitle: 'Hearth & stone',
    icon: Icons.soup_kitchen_rounded,
    accentColor: HeritageColors.cookingClay,
  ),
  crafting(
    id: 'crafting',
    label: 'Crafting',
    subtitle: 'Clay, hide & bone',
    icon: Icons.handyman_rounded,
    accentColor: HeritageColors.craftingOchre,
  ),
  weaving(
    id: 'weaving',
    label: 'Weaving',
    subtitle: 'Looms & fibers',
    icon: Icons.grid_on_rounded,
    accentColor: HeritageColors.weavingIndigo,
  ),
  woodworking(
    id: 'woodworking',
    label: 'Woodworking',
    subtitle: 'Joinery & carving',
    icon: Icons.carpenter_rounded,
    accentColor: HeritageColors.woodworkingWalnut,
  ),
  metalwork(
    id: 'metalwork',
    label: 'Metalwork',
    subtitle: 'Forge & anvil',
    icon: Icons.hardware_rounded,
    accentColor: HeritageColors.metalworkBronze,
  );

  const CraftCategory({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String label;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}
