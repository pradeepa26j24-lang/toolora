import 'package:material_ui/material_ui.dart';

import '../../models/traditional_tool.dart';

abstract final class TraditionalToolsData {
  static const List<TraditionalTool> tools = [
    TraditionalTool(
      id: 'hand-sickle',
      name: 'Hand Sickle',
      category: 'Farming',
      region: 'South Asia',
      description: 'Curved forged-iron blade fitted with a seasoned wooden grip.',
      primaryUse: 'Harvesting grain crops and trimming tall grasses by hand.',
      icon: Icons.agriculture_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'mortar-pestle',
      name: 'Stone Mortar & Pestle',
      category: 'Kitchen',
      region: 'Global Heritage',
      description: 'Hand-carved granite basin paired with a heavy grinding pestle.',
      primaryUse: 'Crushing spices, herbs, and grains to preserve natural aroma.',
      icon: Icons.soup_kitchen_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'wooden-plough',
      name: 'Wooden Plough',
      category: 'Farming',
      region: 'Rural Villages',
      description: 'Traditional timber frame with an iron-tipped share for soil tilling.',
      primaryUse: 'Preparing fields gently while preserving topsoil structure.',
      icon: Icons.grass_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'handloom-shuttle',
      name: 'Handloom Shuttle',
      category: 'Weaving',
      region: 'Textile Clusters',
      description: 'Smoothly polished hardwood boat carrying weft yarn across the warp.',
      primaryUse: 'Weaving handspun cotton and silk fabrics with intricate patterns.',
      icon: Icons.texture_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'potters-wheel',
      name: "Potter's Flywheel",
      category: 'Pottery',
      region: 'Artisan Guilds',
      description: 'Balanced stone-and-wood wheel spun manually for clay shaping.',
      primaryUse: 'Throwing terracotta pots, bowls, and water storage vessels.',
      icon: Icons.circle_outlined,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'chisel-mallet',
      name: 'Wood Chisel & Mallet',
      category: 'Carpentry',
      region: 'Craft Workshops',
      description: 'Beveled steel chisel struck with a dense hardwood mallet.',
      primaryUse: 'Carving joinery, doors, and decorative timber motifs.',
      icon: Icons.carpenter_rounded,
      isPopular: true,
    ),
  ];

  static List<TraditionalTool> get popularTools =>
      tools.where((tool) => tool.isPopular).toList(growable: false);
}
