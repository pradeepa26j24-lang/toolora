import '../models/craft_category.dart';
import '../models/tool_item.dart';

/// Curated offline dataset of traditional tools across the six core crafts.
const List<ToolItem> kSeedTools = [
  ToolItem(
    id: 'kanna-plane',
    name: 'Japanese Kanna Plane',
    localName: '鉋 (Kanna)',
    category: CraftCategory.woodworking,
    region: 'East Asia · Japan',
    era: 'Edo Period – Present',
    purpose: 'Smoothing & finishing timber',
    materials: ['White Oak', 'Laminated Carbon Steel'],
    summary:
        'A traditional wooden-bodied smoothing plane pulled toward the craftsperson rather than pushed.',
    culturalSignificance:
        'Produces ribbon-thin shavings and a glass-smooth surface that naturally repels moisture without sandpaper.',
    isFeatured: true,
  ),
  ToolItem(
    id: 'crescent-sickle',
    name: 'Crescent Harvest Sickle',
    localName: 'Kama / Sickle',
    category: CraftCategory.farming,
    region: 'South & East Asia',
    era: 'Iron Age – Present',
    purpose: 'Harvesting grain & tall grasses',
    materials: ['Forged Iron', 'Seasoned Hardwood'],
    summary:
        'A curved hand blade engineered to gather and slice grain stalks cleanly in a single rhythmic sweep.',
    culturalSignificance:
        'Central to communal rice and wheat harvests, often accompanied by seasonal folk songs and harvest festivals.',
  ),
  ToolItem(
    id: 'winnowing-basket',
    name: 'Woven Winnowing Basket',
    localName: 'Soop / Winnowing Fan',
    category: CraftCategory.farming,
    region: 'South Asia · India',
    era: 'Ancient – Present',
    purpose: 'Separating grain from chaff',
    materials: ['Split Bamboo', 'Cane Binding'],
    summary:
        'A shallow, scoop-shaped woven tray used to separate light chaff from heavy grain using natural breeze.',
    culturalSignificance:
        'Embodies zero-waste agrarian craft, woven by rural artisans from locally harvested bamboo.',
  ),
  ToolItem(
    id: 'molcajete-mortar',
    name: 'Volcanic Stone Molcajete',
    localName: 'Molcaxitl',
    category: CraftCategory.cooking,
    region: 'Mesoamerica · Mexico',
    era: 'Pre-Columbian – Present',
    purpose: 'Grinding spices, chilies & maize',
    materials: ['Basalt Volcanic Stone'],
    summary:
        'A three-legged hand-carved basalt mortar and pestle (tejolote) used for grinding spices, chilies, and maize.',
    culturalSignificance:
        'The porous basalt seasons over decades, imparting subtle mineral depth to salsas and heirloom recipes.',
  ),
  ToolItem(
    id: 'clay-tagine',
    name: 'Earthenware Tagine Pot',
    localName: 'الطاجين (Tajine)',
    category: CraftCategory.cooking,
    region: 'North Africa · Maghreb',
    era: 'Medieval – Present',
    purpose: 'Slow steam hearth cooking',
    materials: ['Red Terracotta Clay', 'Natural Mineral Glaze'],
    summary:
        'A conical clay vessel that traps rising steam and returns condensed moisture gently back into the stew.',
    culturalSignificance:
        'Designed for arid climates where slow, water-conserving hearth cooking brings communities together.',
  ),
  ToolItem(
    id: 'potters-kick-wheel',
    name: "Potter's Kick Wheel",
    localName: 'Chak / Flywheel',
    category: CraftCategory.crafting,
    region: 'Mediterranean & South Asia',
    era: 'Bronze Age – Present',
    purpose: 'Throwing symmetrical clay vessels',
    materials: ['Carved Stone Flywheel', 'Hardwood Axle'],
    summary:
        'A foot-driven momentum wheel allowing potters to shape symmetrical vessels using both hands freely.',
    culturalSignificance:
        'Sustained millennia of everyday storage jars, ceremonial pottery, and architectural terracotta.',
  ),
  ToolItem(
    id: 'bone-stitching-awl',
    name: 'Hand-Carved Bone Awl',
    localName: 'Leather & Basketry Awl',
    category: CraftCategory.crafting,
    region: 'Northern Europe & Plains',
    era: 'Prehistoric – Traditional',
    purpose: 'Piercing leather, bark & basketry',
    materials: ['Polished Antler / Bone', 'Sinew Wrap'],
    summary:
        'A tapered piercing tool used to open clean stitch holes in leather, bark, and coiled basketry.',
    culturalSignificance:
        'Demonstrates resourceful use of natural materials for durable shelter, footwear, and utility goods.',
  ),
  ToolItem(
    id: 'backstrap-loom',
    name: 'Backstrap Loom',
    localName: 'Telar de Cintura',
    category: CraftCategory.weaving,
    region: 'Andes & Mesoamerica',
    era: 'Pre-Columbian – Present',
    purpose: 'Weaving patterned brocade textiles',
    materials: ['Carved Wood Rods', 'Woven Belt', 'Cotton Warp'],
    summary:
        'A portable tension loom anchored between a post and the weaver’s waist, adjusting warp tension by posture.',
    culturalSignificance:
        'Preserves intricate brocade patterns that encode regional identity, lineage, and cosmology.',
  ),
  ToolItem(
    id: 'wooden-drop-spindle',
    name: 'Wooden Drop Spindle',
    localName: 'Takli / Malacate',
    category: CraftCategory.weaving,
    region: 'Global Heritage',
    era: 'Neolithic – Present',
    purpose: 'Spinning raw fiber into yarn',
    materials: ['Turned Hardwood', 'Terracotta Whorl'],
    summary:
        'A weighted rotating shaft that twists raw wool, cotton, or flax fibers into continuous, strong yarn.',
    culturalSignificance:
        'One of humanity’s oldest portable technologies, allowing spinning while walking or tending flocks.',
  ),
  ToolItem(
    id: 'carpenters-adze',
    name: 'Curved Shipwright Adze',
    localName: 'Chona / Adze',
    category: CraftCategory.woodworking,
    region: 'Nordic & Pacific Islands',
    era: 'Viking & Austronesian – Present',
    purpose: 'Hollowing logs & shaping boat hulls',
    materials: ['Forged Steel', 'Ash Handle'],
    summary:
        'A transverse-bladed chopping tool used to hollow logs, shape beams, and fair wooden boat hulls.',
    culturalSignificance:
        'Essential to traditional dugout canoes, longhouses, and timber-framed architecture.',
  ),
  ToolItem(
    id: 'charcoal-forge-bellows',
    name: 'Double-Chamber Forge Bellows',
    localName: 'Fuigo / Hand Bellows',
    category: CraftCategory.metalwork,
    region: 'East Asia & West Africa',
    era: 'Iron Age – Present',
    purpose: 'Feeding air to charcoal forges',
    materials: ['Cedar Planks', 'Treated Hide', 'Clay Tuyere'],
    summary:
        'A hand-operated air pump that feeds steady oxygen into charcoal beds to reach forging temperatures.',
    culturalSignificance:
        'The rhythmic breath of the village smithy, enabling the forging of agricultural blades and ritual bronzes.',
  ),
  ToolItem(
    id: 'repousse-chasing-hammer',
    name: 'Repoussé Chasing Hammer',
    localName: 'Chasing & Planishing Hammer',
    category: CraftCategory.metalwork,
    region: 'Middle East & South Asia',
    era: 'Antiquity – Present',
    purpose: 'Raising relief patterns in metal',
    materials: ['Tempered Steel Head', 'Hickory Handle'],
    summary:
        'A balanced, broad-faced hammer paired with fine punches to raise relief patterns in copper, brass, and silver.',
    culturalSignificance:
        'Used to ornament heirloom trays, lanterns, and ceremonial metalwork passed across generations.',
  ),
];
