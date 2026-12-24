import '../models/craft_category.dart';
import '../models/tool_item.dart';

/// Curated offline dataset of traditional tools across the six core crafts.
const List<ToolItem> kSeedTools = [
  ToolItem(
    id: 'kanna-plane',
    name: 'Japanese Kanna Plane',
    localName: '鉋 (Kanna)',
    phoneticGuide: 'KAHN-nah',
    languageOrigin: 'Japanese',
    category: CraftCategory.woodworking,
    region: 'East Asia · Japan',
    era: 'Edo Period – Present',
    purpose: 'Smoothing & finishing timber',
    history:
        'Evolving from earlier spear-like yariganna scrapers, the block-bodied kanna matured during the Edo period as Japanese temple and residential joinery demanded mirror-smooth cedar and hinoki surfaces without abrasives.',
    uses: [
      'Final surface finishing of temple beams and shoji frames',
      'Cutting ultra-thin, translucent wood shavings for joinery fit',
      'Squaring and truing timber edges prior to mortise-and-tenon assembly',
    ],
    materials: ['White Oak', 'Laminated Carbon Steel'],
    summary:
        'A traditional wooden-bodied smoothing plane pulled toward the craftsperson rather than pushed.',
    culturalSignificance:
        'Produces ribbon-thin shavings and a glass-smooth surface that naturally repels moisture without sandpaper.',
    heritageStory:
        'In Japanese temple carpentry (miyadaiku), a kanna is tuned like a musical instrument—its oak block and laminated steel iron reflect years of apprenticeship.',
    communityTradition:
        'At kezurikai planing festivals, artisans gather to pull paper-thin cedar ribbons and honor centuries of shared joinery lineage.',
    isFeatured: true,
  ),
  ToolItem(
    id: 'crescent-sickle',
    name: 'Crescent Harvest Sickle',
    localName: 'Kama / Sickle',
    phoneticGuide: 'KAH-mah',
    languageOrigin: 'Japanese · South Asian',
    category: CraftCategory.farming,
    region: 'South & East Asia',
    era: 'Iron Age – Present',
    purpose: 'Harvesting grain & tall grasses',
    history:
        'Descending from flint-edged Neolithic reaping knives, forged iron sickles became ubiquitous across Asian rice and wheat terraces, tailored in curvature and tooth serration to local crops.',
    uses: [
      'Reaping rice, wheat, and millet stalks at harvest',
      'Trimming fodder grass and clearing field embankments',
      'Harvesting reeds for thatch roofing and mat weaving',
    ],
    materials: ['Forged Iron', 'Seasoned Hardwood'],
    summary:
        'A curved hand blade engineered to gather and slice grain stalks cleanly in a single rhythmic sweep.',
    culturalSignificance:
        'Central to communal rice and wheat harvests, often accompanied by seasonal folk songs and harvest festivals.',
    heritageStory:
        'Forged by village blacksmiths to match each harvester’s grip, the crescent sickle turns arduous grain reaping into a synchronized, rhythmic craft.',
    communityTradition:
        'Neighbors gather in mutual-aid harvest teams, singing traditional work songs to keep pace as sheaves are bound together.',
  ),
  ToolItem(
    id: 'winnowing-basket',
    name: 'Woven Winnowing Basket',
    localName: 'Soop / Winnowing Fan',
    phoneticGuide: 'SOOP',
    languageOrigin: 'Hindi · South Asian',
    category: CraftCategory.farming,
    region: 'South Asia · India',
    era: 'Ancient – Present',
    purpose: 'Separating grain from chaff',
    history:
        'Used continuously for thousands of years across agrarian villages, the scoop-shaped bamboo winnowing fan relies on aerodynamics and wrist rhythm rather than mechanical sieves.',
    uses: [
      'Tossing threshed grain in a breeze to blow away light chaff',
      'Sorting lentils, spices, and dried seeds by density',
      'Serving as a ceremonial tray during harvest and wedding rituals',
    ],
    materials: ['Split Bamboo', 'Cane Binding'],
    summary:
        'A shallow, scoop-shaped woven tray used to separate light chaff from heavy grain using natural breeze.',
    culturalSignificance:
        'Embodies zero-waste agrarian craft, woven by rural artisans from locally harvested bamboo.',
    heritageStory:
        'Woven from flexible split bamboo and bound with cane, the soop carries generations of rural ecological knowledge in its tight twill weave.',
    communityTradition:
        'Beyond grain cleaning, families decorate winnowing trays for harvest blessings, weddings, and welcoming ceremonies.',
    isRecommended: true,
  ),
  ToolItem(
    id: 'molcajete-mortar',
    name: 'Volcanic Stone Molcajete',
    localName: 'Molcaxitl',
    phoneticGuide: 'mohl-kah-SHEE-tl',
    languageOrigin: 'Nahuatl · Mexican Spanish',
    category: CraftCategory.cooking,
    region: 'Mesoamerica · Mexico',
    era: 'Pre-Columbian – Present',
    purpose: 'Grinding spices, chilies & maize',
    history:
        'Carved from solid vesicular basalt by Nahua and Maya artisans for over two millennia, the three-legged molcajete remains a cornerstone of traditional Mexican kitchens.',
    uses: [
      'Crushing roasted chilies, tomatoes, and garlic into salsa',
      'Grinding toasted spices, cacao nibs, and herbs',
      'Mashing cooked maize and avocados for table-side preparation',
    ],
    materials: ['Basalt Volcanic Stone'],
    summary:
        'A three-legged hand-carved basalt mortar and pestle (tejolote) used for grinding spices, chilies, and maize.',
    culturalSignificance:
        'The porous basalt seasons over decades, imparting subtle mineral depth to salsas and heirloom recipes.',
    heritageStory:
        'Hand-chiseled by stoneworkers in volcanic quarry towns, each molcajete carries the imprint of ancestral Mesoamerican culinary geometry.',
    communityTradition:
        'Often gifted to newlyweds or inherited from grandmothers, a seasoned molcajete anchors Sunday family gatherings around the hearth.',
    isFeatured: true,
  ),
  ToolItem(
    id: 'clay-tagine',
    name: 'Earthenware Tagine Pot',
    localName: 'الطاجين (Tajine)',
    phoneticGuide: 'tah-JEEN',
    languageOrigin: 'Arabic · Amazigh',
    category: CraftCategory.cooking,
    region: 'North Africa · Maghreb',
    era: 'Medieval – Present',
    purpose: 'Slow steam hearth cooking',
    history:
        'Developed by Amazigh communities across North Africa, the tagine’s conical lid was engineered to recycle scarce moisture over low charcoal braziers.',
    uses: [
      'Slow-simmering spiced stews of lamb, poultry, or vegetables',
      'Cooking over open charcoal embers with minimal added water',
      'Serving communal meals directly at the table while retaining heat',
    ],
    materials: ['Red Terracotta Clay', 'Natural Mineral Glaze'],
    summary:
        'A conical clay vessel that traps rising steam and returns condensed moisture gently back into the stew.',
    culturalSignificance:
        'Designed for arid climates where slow, water-conserving hearth cooking brings communities together.',
    heritageStory:
        'Shaped from iron-rich North African clay, the conical tagine embodies resourcefulness—capturing every drop of rising steam in dry landscapes.',
    communityTradition:
        'Placed at the center of a low table, a single shared tagine invites family and guests to dine together from the same earthenware vessel.',
    isRecommended: true,
  ),
  ToolItem(
    id: 'potters-kick-wheel',
    name: "Potter's Kick Wheel",
    localName: 'Chak / Flywheel',
    phoneticGuide: 'CHAHK',
    languageOrigin: 'Hindi · Mediterranean',
    category: CraftCategory.crafting,
    region: 'Mediterranean & South Asia',
    era: 'Bronze Age – Present',
    purpose: 'Throwing symmetrical clay vessels',
    history:
        'The heavy flywheel kick wheel transformed ancient hand-built pottery into a rapid, continuous craft, letting potters regulate rotational speed with their feet.',
    uses: [
      'Throwing water jars, cooking pots, and oil lamps',
      'Trimming leather-hard vessels with wooden ribs and bamboo knives',
      'Applying slip bands and concentric decorative grooves',
    ],
    materials: ['Carved Stone Flywheel', 'Hardwood Axle'],
    summary:
        'A foot-driven momentum wheel allowing potters to shape symmetrical vessels using both hands freely.',
    culturalSignificance:
        'Sustained millennia of everyday storage jars, ceremonial pottery, and architectural terracotta.',
    heritageStory:
        'Powered solely by the potter’s rhythmic footwork, the kick wheel turns river clay into cool water vessels and kiln-fired homeware.',
    communityTradition:
        'In pottery quarters, entire families share clay preparation, wheel throwing, and communal kiln firings ahead of seasonal markets.',
  ),
  ToolItem(
    id: 'bone-stitching-awl',
    name: 'Hand-Carved Bone Awl',
    localName: 'Leather & Basketry Awl',
    phoneticGuide: 'AWL',
    languageOrigin: 'Old English · Plains Craft',
    category: CraftCategory.crafting,
    region: 'Northern Europe & Plains',
    era: 'Prehistoric – Traditional',
    purpose: 'Piercing leather, bark & basketry',
    history:
        'Before steel needles were widespread, craftspeople shaped dense antler and leg bones into smooth, tapered awls that parted fibers without cutting them.',
    uses: [
      'Piercing tanned hides for moccasins, satchels, and garments',
      'Opening pathways in coiled willow and sweetgrass baskets',
      'Lacing birchbark containers with spruce root or sinew',
    ],
    materials: ['Polished Antler / Bone', 'Sinew Wrap'],
    summary:
        'A tapered piercing tool used to open clean stitch holes in leather, bark, and coiled basketry.',
    culturalSignificance:
        'Demonstrates resourceful use of natural materials for durable shelter, footwear, and utility goods.',
    heritageStory:
        'Polished smooth over years of handwork, a bone awl reflects a deep ethic of honoring every part of the animal and forest.',
    communityTradition:
        'Elders teach younger makers to stitch moccasins, birchbark baskets, and winter gear during winter storytelling evenings.',
  ),
  ToolItem(
    id: 'backstrap-loom',
    name: 'Backstrap Loom',
    localName: 'Telar de Cintura',
    phoneticGuide: 'teh-LAR deh seen-TOO-rah',
    languageOrigin: 'Spanish · Andean & Maya',
    category: CraftCategory.weaving,
    region: 'Andes & Mesoamerica',
    era: 'Pre-Columbian – Present',
    purpose: 'Weaving patterned brocade textiles',
    history:
        'Depicted on ancient Maya ceramics and Andean textiles, the backstrap loom requires only wooden sticks, a waist strap, and a tree or post—rolling up compactly for travel.',
    uses: [
      'Weaving ceremonial huipiles, belts, and carrying cloths',
      'Creating supplementary-weft brocade motifs by hand-picking warp threads',
      'Controlling warp tension dynamically through body lean',
    ],
    materials: ['Carved Wood Rods', 'Woven Belt', 'Cotton Warp'],
    summary:
        'A portable tension loom anchored between a post and the weaver’s waist, adjusting warp tension by posture.',
    culturalSignificance:
        'Preserves intricate brocade patterns that encode regional identity, lineage, and cosmology.',
    heritageStory:
        'Every motif woven on a backstrap loom acts as a living textile language, recording mountains, rivers, and ancestral stories in thread.',
    communityTradition:
        'Weavers sit together in courtyard circles, sharing natural dye recipes and passing pattern memory from mother to daughter.',
    isFeatured: true,
  ),
  ToolItem(
    id: 'wooden-drop-spindle',
    name: 'Wooden Drop Spindle',
    localName: 'Takli / Malacate',
    phoneticGuide: 'TAHK-lee / mah-lah-KAH-teh',
    languageOrigin: 'Hindi · Nahuatl',
    category: CraftCategory.weaving,
    region: 'Global Heritage',
    era: 'Neolithic – Present',
    purpose: 'Spinning raw fiber into yarn',
    history:
        'Archaeological spindle whorls from nearly every inhabited continent show how the drop spindle enabled continuous yarn production long before the spinning wheel.',
    uses: [
      'Spinning carded sheep wool, alpaca, cotton, or flax into thread',
      'Plying multiple single strands together for stronger cordage',
      'Producing fine, uniform yarn while walking or herding',
    ],
    materials: ['Turned Hardwood', 'Terracotta Whorl'],
    summary:
        'A weighted rotating shaft that twists raw wool, cotton, or flax fibers into continuous, strong yarn.',
    culturalSignificance:
        'One of humanity’s oldest portable technologies, allowing spinning while walking or tending flocks.',
    heritageStory:
        'With just a carved wooden shaft and clay whorl, the drop spindle transforms raw fleece or cotton bolls into resilient, even yarn.',
    communityTradition:
        'Shepherds and villagers spin continuously while walking mountain paths or conversing at dusk in community plazas.',
  ),
  ToolItem(
    id: 'carpenters-adze',
    name: 'Curved Shipwright Adze',
    localName: 'Chona / Adze',
    phoneticGuide: 'CHOH-nah',
    languageOrigin: 'Japanese · Nordic',
    category: CraftCategory.woodworking,
    region: 'Nordic & Pacific Islands',
    era: 'Viking & Austronesian – Present',
    purpose: 'Hollowing logs & shaping boat hulls',
    history:
        'Independently perfected by Nordic shipwrights and Pacific navigators, the curved adze bridges the gap between axe and chisel for shaping large timber.',
    uses: [
      'Hollowing cedar and breadfruit logs into dugout canoes',
      'Dressing rough-hewn oak planks and timber beams',
      'Carving curved ribs and architectural brackets',
    ],
    materials: ['Forged Steel', 'Ash Handle'],
    summary:
        'A transverse-bladed chopping tool used to hollow logs, shape beams, and fair wooden boat hulls.',
    culturalSignificance:
        'Essential to traditional dugout canoes, longhouses, and timber-framed architecture.',
    heritageStory:
        'Guided by eye and rhythm, the shipwright adze hollows giant logs into ocean-going vessels and hand-hewn longhouse beams.',
    communityTradition:
        'Canoe-carving and boat-building projects unite master carvers, apprentices, and elders in ceremonial launches.',
    isRecommended: true,
  ),
  ToolItem(
    id: 'charcoal-forge-bellows',
    name: 'Double-Chamber Forge Bellows',
    localName: 'Fuigo / Hand Bellows',
    phoneticGuide: 'FWEE-goh',
    languageOrigin: 'Japanese',
    category: CraftCategory.metalwork,
    region: 'East Asia & West Africa',
    era: 'Iron Age – Present',
    purpose: 'Feeding air to charcoal forges',
    history:
        'Using twin wooden pistons or paired hide chambers, traditional bellows deliver an uninterrupted stream of air on both the push and pull strokes.',
    uses: [
      'Raising charcoal beds to welding and forging temperatures',
      'Controlling oxidation zones when heat-treating blades',
      'Smelting bog iron and bloomery ores in clay furnaces',
    ],
    materials: ['Cedar Planks', 'Treated Hide', 'Clay Tuyere'],
    summary:
        'A hand-operated air pump that feeds steady oxygen into charcoal beds to reach forging temperatures.',
    culturalSignificance:
        'The rhythmic breath of the village smithy, enabling the forging of agricultural blades and ritual bronzes.',
    heritageStory:
        'As cedar pistons pump air into glowing pine charcoal, the fuigo turns raw iron sand and ore into tools of daily livelihood.',
    communityTradition:
        'Blacksmiths hold a respected role in rural towns, maintaining plows, sickles, and festival bells for the whole community.',
    isFeatured: true,
  ),
  ToolItem(
    id: 'repousse-chasing-hammer',
    name: 'Repoussé Chasing Hammer',
    localName: 'Chasing & Planishing Hammer',
    phoneticGuide: 'reh-poo-SAY',
    languageOrigin: 'French · Bazaar Craft',
    category: CraftCategory.metalwork,
    region: 'Middle East & South Asia',
    era: 'Antiquity – Present',
    purpose: 'Raising relief patterns in metal',
    history:
        'Paired with pitch bowls and steel punches, the wide-faced chasing hammer has shaped copper, brass, and silver relief work in bazaars and guilds for centuries.',
    uses: [
      'Striking chasing punches to outline floral and geometric reliefs',
      'Planishing raised copper vessels to harden and smooth surfaces',
      'Finishing brass trays, ewers, and architectural plaques',
    ],
    materials: ['Tempered Steel Head', 'Hickory Handle'],
    summary:
        'A balanced, broad-faced hammer paired with fine punches to raise relief patterns in copper, brass, and silver.',
    culturalSignificance:
        'Used to ornament heirloom trays, lanterns, and ceremonial metalwork passed across generations.',
    heritageStory:
        'Tap by tap over warm pitch, the chasing hammer coaxes flat copper and brass into shimmering geometric and floral reliefs.',
    communityTradition:
        'Coppersmith bazaars echo with the steady cadence of planishing hammers, preserving guild apprenticeships across generations.',
    isRecommended: true,
  ),
];
