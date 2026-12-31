import 'package:material_ui/material_ui.dart';

import '../../models/tool_category.dart';
import '../../models/traditional_tool.dart';

abstract final class TraditionalToolsData {
  static const List<ToolCategory> categories = [
    ToolCategory(
      id: 'agriculture',
      name: 'Agriculture',
      description: 'Tilling, harvesting, and irrigation implements',
      icon: Icons.agriculture_rounded,
    ),
    ToolCategory(
      id: 'cooking',
      name: 'Cooking',
      description: 'Stone grinders, clay vessels, and hearth utensils',
      icon: Icons.soup_kitchen_rounded,
    ),
    ToolCategory(
      id: 'carpentry',
      name: 'Carpentry',
      description: 'Hand planes, chisels, mallets, and joinery tools',
      icon: Icons.carpenter_rounded,
    ),
    ToolCategory(
      id: 'blacksmith',
      name: 'Blacksmith',
      description: 'Anvils, tongs, bellows, and forging hammers',
      icon: Icons.hardware_rounded,
    ),
    ToolCategory(
      id: 'pottery',
      name: 'Pottery',
      description: 'Flywheels, ribs, and clay shaping paddles',
      icon: Icons.circle_outlined,
    ),
    ToolCategory(
      id: 'household',
      name: 'Household Tools',
      description: 'Winnowing baskets, oil lamps, and daily utilities',
      icon: Icons.home_repair_service_rounded,
    ),
  ];

  static const List<TraditionalTool> tools = [
    TraditionalTool(
      id: 'hand-sickle',
      name: 'Hand Sickle',
      category: 'Agriculture',
      region: 'South Asia',
      description: 'Curved forged-iron blade fitted with a seasoned wooden grip.',
      primaryUse: 'Harvesting grain crops and trimming tall grasses by hand.',
      icon: Icons.agriculture_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'wooden-plough',
      name: 'Wooden Plough',
      category: 'Agriculture',
      region: 'Rural Villages',
      description: 'Traditional timber frame with an iron-tipped share for soil tilling.',
      primaryUse: 'Preparing fields gently while preserving topsoil structure.',
      icon: Icons.grass_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'mortar-pestle',
      name: 'Stone Mortar & Pestle',
      category: 'Cooking',
      region: 'Global Heritage',
      description: 'Hand-carved granite basin paired with a heavy grinding pestle.',
      primaryUse: 'Crushing spices, herbs, and grains to preserve natural aroma.',
      icon: Icons.soup_kitchen_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'earthen-handi',
      name: 'Earthen Clay Pot',
      category: 'Cooking',
      region: 'South Asia',
      description: 'Unpolished terracotta vessel shaped for slow hearth simmering.',
      primaryUse: 'Slow-cooking stews and grains with natural mineral warmth.',
      icon: Icons.rice_bowl_rounded,
      isPopular: false,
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
    TraditionalTool(
      id: 'forging-anvil',
      name: 'Forging Anvil & Tongs',
      category: 'Blacksmith',
      region: 'Ironworking Guilds',
      description: 'Heavy wrought-iron block paired with long-handled smithing tongs.',
      primaryUse: 'Shaping red-hot iron into blades, hinges, and farm implements.',
      icon: Icons.hardware_rounded,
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
      id: 'winnowing-basket',
      name: 'Bamboo Winnowing Basket',
      category: 'Household Tools',
      region: 'Rural Homes',
      description: 'Flat hand-woven bamboo tray with a raised rim on three sides.',
      primaryUse: 'Separating chaff from harvested rice and pulses in the breeze.',
      icon: Icons.home_repair_service_rounded,
      isPopular: false,
    ),
  ];

  static List<TraditionalTool> get popularTools =>
      tools.where((tool) => tool.isPopular).toList(growable: false);
}
