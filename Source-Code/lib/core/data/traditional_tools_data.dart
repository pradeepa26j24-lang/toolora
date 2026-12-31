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
    // Agriculture (4)
    TraditionalTool(
      id: 'aruval-sickle',
      name: 'Aruval (Hand Sickle)',
      category: 'Agriculture',
      region: 'Tamil Nadu & South India',
      description:
          'Curved forged-iron blade with fine serrations fitted into a seasoned wooden grip.',
      primaryUse: 'Harvesting paddy, millets, and fodder grasses cleanly by hand.',
      materials: 'Forged high-carbon iron, neem or tamarind wood handle',
      users: 'Paddy farmers, rural harvesters, and livestock keepers',
      icon: Icons.agriculture_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'kalappai-plough',
      name: 'Kalappai (Wooden Plough)',
      category: 'Agriculture',
      region: 'Pan-Indian Rural Belt',
      description:
          'Traditional timber plough frame with a replaceable iron-tipped share.',
      primaryUse: 'Aerating and furrowing soil while preserving topsoil moisture.',
      materials: 'Teak or babul hardwood, wrought-iron ploughshare',
      users: 'Dryland and wetland cultivators',
      icon: Icons.grass_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'kalaikottu-hoe',
      name: 'Kalaikottu (Weeding Hoe)',
      category: 'Agriculture',
      region: 'South & Central India',
      description:
          'Short-handled angled iron blade designed for precise root-level weeding.',
      primaryUse: 'Removing weeds around tender saplings and loosening crusted soil.',
      materials: 'Tempered iron blade, bamboo or country-wood handle',
      users: 'Vegetable growers and orchard caretakers',
      icon: Icons.eco_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'yetram-water-lift',
      name: 'Yetram (Counterweight Water Lift)',
      category: 'Agriculture',
      region: 'Cauvery & Godavari Deltas',
      description:
          'Pivoted wooden lever beam with a stone counterweight and leather/iron bucket.',
      primaryUse: 'Drawing irrigation water from shallow open wells manually.',
      materials: 'Palmyra trunk beam, coir rope, iron or leather bucket',
      users: 'Small-farm irrigators and village gardeners',
      icon: Icons.water_drop_rounded,
      isPopular: false,
    ),

    // Cooking (4)
    TraditionalTool(
      id: 'ammikallu-grinder',
      name: 'Ammikallu (Flat Grinding Stone)',
      category: 'Cooking',
      region: 'South India',
      description:
          'Hand-chiseled flat granite slab paired with a cylindrical rolling stone.',
      primaryUse: 'Grinding fresh masala pastes, chutneys, and spice blends.',
      materials: 'Fine-grained black granite',
      users: 'Home cooks and traditional temple kitchens',
      icon: Icons.soup_kitchen_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'aatukal-grinder',
      name: 'Aatukal (Wet Stone Grinder)',
      category: 'Cooking',
      region: 'Tamil Nadu & Kerala',
      description:
          'Hollowed circular stone mortar with a heavy rotating stone pestle.',
      primaryUse: 'Grinding soaked rice and lentils into airy idli and dosa batter.',
      materials: 'Carved granite base and cylindrical stone pestle',
      users: 'Households and community feast cooks',
      icon: Icons.blender_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'manpanai-pot',
      name: 'Manpanai (Earthen Clay Pot)',
      category: 'Cooking',
      region: 'Pan-Indian Villages',
      description:
          'Unpolished porous terracotta pot fired in traditional wood kilns.',
      primaryUse: 'Slow-cooking curries, pongal, and herbal decoctions.',
      materials: 'Natural river clay and fine sand',
      users: 'Rural households and traditional culinary artisans',
      icon: Icons.rice_bowl_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'ural-ulakkai',
      name: 'Ural & Ulakkai (Mortar & Pestle)',
      category: 'Cooking',
      region: 'All across India',
      description:
          'Deep stone mortar paired with a tall brass-ringed hardwood pounder.',
      primaryUse: 'Dehusking paddy and pounding dry spices or flours.',
      materials: 'Granite stone mortar, teakwood pestle with iron ferrule',
      users: 'Village families and spice processors',
      icon: Icons.grain_rounded,
      isPopular: false,
    ),

    // Carpentry (3)
    TraditionalTool(
      id: 'uli-suththi',
      name: 'Uli & Suththi (Wood Chisel & Mallet)',
      category: 'Carpentry',
      region: 'Chettinad & Craft Clusters',
      description:
          'Beveled hand-forged steel chisel struck with a balanced hardwood mallet.',
      primaryUse: 'Carving mortise-and-tenon joinery, pillars, and temple doors.',
      materials: 'Forged carbon steel, rosewood or tamarind wood',
      users: 'Traditional woodworkers (Aasari) and temple carvers',
      icon: Icons.carpenter_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'randha-plane',
      name: 'Randha (Wooden Hand Plane)',
      category: 'Carpentry',
      region: 'North & South India',
      description:
          'Solid hardwood block housing an angled steel blade secured by a wedge.',
      primaryUse: 'Smoothing rough-sawn planks and leveling door frames.',
      materials: 'Rosewood or babool block, tempered steel iron',
      users: 'Furniture makers and village carpenters',
      icon: Icons.handyman_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'kai-arambam-saw',
      name: 'Kai Arambam (Traditional Hand Saw)',
      category: 'Carpentry',
      region: 'Pan-Indian Workshops',
      description:
          'Pull-cut serrated steel blade mounted in a curved wooden grip.',
      primaryUse: 'Cross-cutting seasoned timber beams and bamboo poles.',
      materials: 'Spring steel blade, seasoned jackfruit wood handle',
      users: 'Carpenters, cart builders, and bamboo crafters',
      icon: Icons.build_rounded,
      isPopular: false,
    ),

    // Blacksmith (3)
    TraditionalTool(
      id: 'patrai-anvil',
      name: 'Patrai & Kooru (Forging Anvil & Tongs)',
      category: 'Blacksmith',
      region: 'Indian Smithy Guilds',
      description:
          'Heavy wrought-iron forging block paired with long-jawed smithing tongs.',
      primaryUse: 'Holding and shaping glowing iron into sickles, hinges, and axes.',
      materials: 'Cast and wrought iron, mild steel tongs',
      users: 'Village blacksmiths (Kammalar / Lohar)',
      icon: Icons.hardware_rounded,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'thuruthi-bellows',
      name: 'Thuruthi (Leather Bellows)',
      category: 'Blacksmith',
      region: 'Rural Forge Workshops',
      description:
          'Twin-chambered hand-pumped leather bellows feeding air into charcoal.',
      primaryUse: 'Raising forge temperatures rapidly for iron smelting and shaping.',
      materials: 'Tanned goat leather, bamboo nozzle, wooden paddles',
      users: 'Blacksmiths and brass founders',
      icon: Icons.air_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'kudam-hammer',
      name: 'Kudam (Forging Sledge Hammer)',
      category: 'Blacksmith',
      region: 'Metalcraft Villages',
      description:
          'Double-faced heavy iron hammer fitted onto a shock-absorbing shaft.',
      primaryUse: 'Drawing out heated iron bars and flattening ploughshares.',
      materials: 'Forged iron head, seasoned bamboo or wood handle',
      users: 'Master smiths and forge apprentices',
      icon: Icons.gavel_rounded,
      isPopular: false,
    ),

    // Pottery (4)
    TraditionalTool(
      id: 'sakkaram-wheel',
      name: "Sakkaram (Potter's Flywheel)",
      category: 'Pottery',
      region: 'Pan-Indian Potter Quarters',
      description:
          'Balanced stone-and-clay flywheel spun with a bamboo stick for inertia.',
      primaryUse: 'Throwing terracotta pots, lamps, and water storage vessels.',
      materials: 'Granite hub, sun-baked clay rim, wooden spokes',
      users: 'Traditional potters (Kuyavar / Kumhar)',
      icon: Icons.circle_outlined,
      isPopular: true,
    ),
    TraditionalTool(
      id: 'thattu-palagai',
      name: 'Thattu Palagai (Clay Beating Paddle)',
      category: 'Pottery',
      region: 'South & East India',
      description:
          'Flat carved wooden paddle used alongside a smooth river-stone anvil.',
      primaryUse: 'Expanding and thinning pot walls evenly before kiln firing.',
      materials: 'Seasoned teakwood paddle, smooth river pebble',
      users: 'Earthenware potters',
      icon: Icons.layers_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'kuyavan-kambi',
      name: 'Kuyavan Kambi (Trimming Wire)',
      category: 'Pottery',
      region: 'Craft Villages',
      description:
          'Twisted brass or copper wire tied between two small wooden toggles.',
      primaryUse: 'Slicing finished clay vessels cleanly off the spinning wheel.',
      materials: 'Twisted brass wire, bamboo toggle handles',
      users: 'Wheel-throwing potters',
      icon: Icons.content_cut_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'kaliman-koodai',
      name: 'Kaliman Koodai (Clay Kneading Basin)',
      category: 'Pottery',
      region: 'Rural Pottery Yards',
      description:
          'Wide stone-lined trough for soaking, sieving, and wedging raw clay.',
      primaryUse: 'Preparing bubble-free, plastic clay dough for throwing.',
      materials: 'Dressed granite slabs and lime mortar',
      users: 'Pottery families and terracotta sculptors',
      icon: Icons.workspaces_rounded,
      isPopular: false,
    ),

    // Household Tools (4)
    TraditionalTool(
      id: 'muram-basket',
      name: 'Muram (Bamboo Winnowing Basket)',
      category: 'Household Tools',
      region: 'All across India',
      description:
          'Lightweight scoop-shaped tray woven tightly from split bamboo strips.',
      primaryUse: 'Separating husk, bran, and stones from rice, millets, and pulses.',
      materials: 'Split seasoned bamboo, natural cane binding',
      users: 'Home cooks, grain cleaners, and rural households',
      icon: Icons.home_repair_service_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'kuthuvilakku-lamp',
      name: 'Kuthuvilakku (Brass Oil Lamp)',
      category: 'Household Tools',
      region: 'South India',
      description:
          'Tall multi-wick cast-brass standing lamp with a lotus-shaped base.',
      primaryUse: 'Providing warm illumination during evening prayers and festivals.',
      materials: 'Cast brass (bell metal), cotton wicks, sesame oil',
      users: 'Families, cultural halls, and heritage homes',
      icon: Icons.light_mode_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'thookku-chatti',
      name: 'Thookku Chatti (Brass Carrier Pot)',
      category: 'Household Tools',
      region: 'Tamil Nadu & Karnataka',
      description:
          'Sturdy tinned-brass vessel with a hinged arch handle for carrying liquids.',
      primaryUse: 'Transporting milk, buttermilk, or cooked meals to fields.',
      materials: 'Forged brass with food-safe tin lining',
      users: 'Farm families and village travelers',
      icon: Icons.takeout_dining_rounded,
      isPopular: false,
    ),
    TraditionalTool(
      id: 'olai-koodai',
      name: 'Olai Koodai (Palm-Leaf Basket)',
      category: 'Household Tools',
      region: 'Coastal & Rural India',
      description:
          'Breathable hand-plaited basket crafted from dried palmyra palm fronds.',
      primaryUse: 'Storing harvested produce, dry grains, and market groceries.',
      materials: 'Sun-dried palmyra palm leaves',
      users: 'Market vendors and eco-conscious households',
      icon: Icons.shopping_basket_rounded,
      isPopular: false,
    ),
  ];

  static List<TraditionalTool> get popularTools =>
      tools.where((tool) => tool.isPopular).toList(growable: false);
}
