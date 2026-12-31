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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Sickle.jpg/640px-Sickle.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/0/08/Wooden_plough_in_India.jpg/640px-Wooden_plough_in_India.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Garden_hoe.jpg/640px-Garden_hoe.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Shadoof_India.jpg/640px-Shadoof_India.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Ammikallu.jpg/640px-Ammikallu.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f1/Stone_grinder_India.jpg/640px-Stone_grinder_India.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/4/45/Indian_clay_pots.jpg/640px-Indian_clay_pots.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/1/19/Stone_mortar_and_pestle.jpg/640px-Stone_mortar_and_pestle.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7c/Wood_chisel_and_mallet.jpg/640px-Wood_chisel_and_mallet.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/8/87/Wooden_hand_plane.jpg/640px-Wooden_hand_plane.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Hand_saw_woodworking.jpg/640px-Hand_saw_woodworking.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/9/95/Blacksmith_anvil_and_tongs.jpg/640px-Blacksmith_anvil_and_tongs.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d3/Blacksmith_bellows.jpg/640px-Blacksmith_bellows.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/4/49/Blacksmith_hammer.jpg/640px-Blacksmith_hammer.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Indian_potters_wheel.jpg/640px-Indian_potters_wheel.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Pottery_paddle_and_anvil.jpg/640px-Pottery_paddle_and_anvil.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/3/34/Pottery_cut_off_wire.jpg/640px-Pottery_cut_off_wire.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Clay_preparation_pottery.jpg/640px-Clay_preparation_pottery.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/75/Winnowing_basket_India.jpg/640px-Winnowing_basket_India.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/2/26/Kuthuvilakku.jpg/640px-Kuthuvilakku.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b4/Brass_tiffin_carrier.jpg/640px-Brass_tiffin_carrier.jpg',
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
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Palm_leaf_basket.jpg/640px-Palm_leaf_basket.jpg',
      icon: Icons.shopping_basket_rounded,
      isPopular: false,
    ),
  ];

  static List<TraditionalTool> get popularTools =>
      tools.where((tool) => tool.isPopular).toList(growable: false);

  static const Map<String, String> interestingFacts = {
    'aruval-sickle':
        'Micro-serrations along an Aruval blade are hand-chiseled by a village smith so stalks are gripped and sliced without crushing the grain.',
    'kalappai-plough':
        'A traditional Kalappai leaves beneficial soil microbes undisturbed because it parts the earth gently rather than inverting deep subsoil.',
    'kalaikottu-hoe':
        'Its angled neck lets farmers weed tightly between narrow crop rows while keeping a natural wrist posture.',
    'yetram-water-lift':
        'An experienced Yetram operator uses body weight as a counter-balance, lifting hundreds of liters per hour without any fuel.',
    'ammikallu-grinder':
        'Rolling stone over granite keeps spices cool, preserving volatile essential oils that high-speed electric blades often burn off.',
    'aatukal-grinder':
        'The slow circular friction of an Aatukal traps tiny air pockets in lentil batter, making idlis noticeably softer.',
    'manpanai-pot':
        'Alkaline river clay naturally balances acidic ingredients like tamarind and tomatoes while imparting an earthy aroma.',
    'ural-ulakkai':
        'Rhythmic pounding in a stone Ural was historically accompanied by folk songs that paced community grain-dehusking.',
    'uli-suththi':
        'Traditional Chettinad houses built with Uli & Suththi joinery lock timber beams together with wooden pegs and zero iron nails.',
    'randha-plane':
        'Woodworkers tap the rear of the wooden Randha block with a mallet to adjust blade depth down to a fraction of a millimeter.',
    'kai-arambam-saw':
        'Unlike Western push saws, the Kai Arambam cuts on the pull stroke, allowing a thinner blade that wastes less timber.',
    'patrai-anvil':
        'A skilled blacksmith can judge iron temperature to within 50°C just by watching the glow shift from cherry red to straw yellow.',
    'thuruthi-bellows':
        'Twin leather chambers alternate smoothly so the charcoal bed receives a continuous, steady stream of oxygen.',
    'kudam-hammer':
        'The slight flex of a seasoned bamboo shaft absorbs shock before it reaches the smith’s elbows during hours of forging.',
    'sakkaram-wheel':
        'Once spun up with a bamboo rod, the heavy clay-and-stone rim of a Sakkaram holds enough momentum to shape several pots in one spin.',
    'thattu-palagai':
        'Beating clay between a wooden paddle and a smooth river pebble compresses pores, making water pots naturally leak-proof and cooling.',
    'kuyavan-kambi':
        'Twisted brass wire creates a micro-saw effect that slices wet clay cleanly off the wheel without warping the base.',
    'kaliman-koodai':
        'Potters often age wet clay in stone basins for days so natural fermentation improves plasticity and strength.',
    'muram-basket':
        'The raised three-sided rim of a Muram channels a light breeze to carry away lighter chaff while heavy grains drop straight back.',
    'kuthuvilakku-lamp':
        'Lighting a brass Kuthuvilakku with sesame oil produces a steady, low-soot flame valued for indoor evening illumination.',
    'thookku-chatti':
        'Traditional tin-lining (kalai) prevents acidic buttermilk or curries from reacting with brass while keeping contents cool.',
    'olai-koodai':
        'Palmyra palm fibers naturally resist moisture and allow airflow, keeping harvested vegetables fresh without plastic.',
  };

  static String factFor(TraditionalTool tool) =>
      interestingFacts[tool.id] ??
      'Crafted from locally sourced natural materials for generations of sustainable daily use.';
}
