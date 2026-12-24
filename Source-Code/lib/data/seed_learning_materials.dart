import '../models/craft_category.dart';
import '../models/learning_material.dart';

/// Curated offline educational articles explaining how traditional tools are made and used.
const List<LearningMaterial> kSeedLearningMaterials = [
  LearningMaterial(
    id: 'pull-plane-joinery',
    title: 'Why Pulling Planes Create Mirror-Smooth Timber',
    type: LearningMaterialType.workshopNote,
    category: CraftCategory.woodworking,
    durationLabel: '6 min read',
    summary:
        'Explore how Edo-period carpenters tuned wooden kanna blocks and laminated steel irons to shear wood fibers cleanly without sandpaper.',
    howItIsMade:
        'A blacksmith forge-welds a thin layer of high-carbon steel onto a softer wrought-iron body, shapes the bevel by hand, and tempers it in water. Separately, a block maker seasons quarter-sawn Japanese white oak for years before chiseling a precision-tapered throat to seat the blade at a 38°–42° bed angle.',
    howItIsUsed:
        'The carpenter tunes the blade projection with light wooden-mallet taps, braces the timber against a planing beam, and pulls the kanna smoothly toward the chest in long, rhythmic strokes—producing translucent shavings and a burnished, water-repellent surface.',
    craftsmanNote:
        'A well-tuned kanna sole only contacts the wood at two or three razor-thin points, reducing friction while keeping the cut dead flat.',
    keyTakeaways: [
      'Pulling toward the body engages core posture for steady, chatter-free strokes.',
      'Laminated carbon steel pairs a hard cutting edge with a shock-absorbing iron backing.',
      'Sheared cell walls seal naturally against moisture, outlasting sanded surfaces.',
    ],
    relatedToolIds: ['kanna-plane', 'carpenters-adze'],
  ),
  LearningMaterial(
    id: 'volcanic-stone-seasoning',
    title: 'Basalt & Clay: Traditional Hearth Vessels',
    type: LearningMaterialType.historicalEssay,
    category: CraftCategory.cooking,
    durationLabel: '5 min read',
    summary:
        'Discover how porous volcanic stone molcajetes and conical terracotta tagines regulate heat, moisture, and mineral flavor.',
    howItIsMade:
        'Artisans quarry solid blocks of vesicular basalt and chip away the tripod legs and deep bowl using tempered stone chisels and hammers. For tagines, potters throw iron-rich red clay on a kick wheel, shape the tall conical lid, and fire the vessel in wood-heated kilns.',
    howItIsUsed:
        'A new molcajete is seasoned by grinding raw rice and coarse salt until the stone dust clears; cooks then press and roll the tejolote pestle to crush roasted chilies and spices, releasing essential oils. Tagines sit over low charcoal embers so steam condenses inside the cone and bastes the stew.',
    craftsmanNote:
        'Never wash an unglazed molcajete or clay tagine with soap—warm water and a stiff plant-fiber brush preserve decades of natural seasoning.',
    keyTakeaways: [
      'Seasoning a new basalt molcajete with raw rice removes grit and polishes grinding pores.',
      'Conical tagine lids condense rising steam back into the dish for arid-climate cooking.',
      'Slow thermal mass prevents scorching over open charcoal embers.',
    ],
    relatedToolIds: ['molcajete-mortar', 'clay-tagine'],
  ),
  LearningMaterial(
    id: 'backstrap-tension-weaving',
    title: 'Posture as Tension: Reading Backstrap Textiles',
    type: LearningMaterialType.fieldGuide,
    category: CraftCategory.weaving,
    durationLabel: '7 min read',
    summary:
        'Learn how weavers across the Andes and Mesoamerica use body movement to control warp tension and encode regional motifs.',
    howItIsMade:
        'The loom is assembled from smooth, hand-carved hardwood rods, lease sticks, a polished sword batten, and a woven waist strap. Yarn is spun beforehand on a weighted drop spindle from carded cotton or wool and dyed with indigo, cochineal, or tree bark.',
    howItIsUsed:
        'One end of the warp is tied to a post or tree while the weaver secures the strap around their lower back. By leaning slightly backward to tighten or forward to slacken, the weaver lifts heddle rods, passes the shuttle, and beats each weft row tight with the wooden batten.',
    craftsmanNote:
        'Because the warp is anchored to the weaver’s own body, every finished cloth carries the physical rhythm of its maker.',
    keyTakeaways: [
      'Leaning forward or back adjusts warp tension instantaneously without mechanical gears.',
      'Supplementary-weft brocade patterns preserve community lineage and symbolism.',
      'Hand-spun drop-spindle yarn provides the elasticity needed for balanced tension.',
    ],
    relatedToolIds: ['backstrap-loom', 'wooden-drop-spindle'],
  ),
  LearningMaterial(
    id: 'charcoal-forge-airflow',
    title: 'The Breath of the Smithy: Bellows & Relief Metal',
    type: LearningMaterialType.preservationGuide,
    category: CraftCategory.metalwork,
    durationLabel: '5 min read',
    summary:
        'Understand how double-chamber wooden bellows sustain forging temperatures and how chasing hammers raise intricate brass reliefs.',
    howItIsMade:
        'Joiners build a tight cedar box fitted with leather flapper valves and a feather-sealed wooden piston connected to a clay tuyere nozzle. Chasing hammers are forged from medium-carbon steel, heat-treated at the broad face, and wedged onto springy hickory handles.',
    howItIsUsed:
        'An assistant or smith pumps the bellows handle in steady strokes to feed oxygen into pine charcoal until iron glows bright orange. For ornament, sheet copper is pressed onto warm pitch and tapped with chasing punches and a planishing hammer to raise crisp floral reliefs.',
    craftsmanNote:
        'Experienced smiths judge forge temperature by the color of the glow and the pitch of the air rushing through the tuyere.',
    keyTakeaways: [
      'Continuous airflow keeps charcoal beds above 1,100 °C with minimal fuel waste.',
      'Pitch bowls support thin copper and silver sheets while chasing punches form relief.',
      'Light beeswax or mineral oil coats preserve forged iron tools against humidity.',
    ],
    relatedToolIds: ['charcoal-forge-bellows', 'repousse-chasing-hammer'],
  ),
  LearningMaterial(
    id: 'zero-waste-harvest',
    title: 'Rhythm of the Harvest: Sickle & Winnowing Fan',
    type: LearningMaterialType.fieldGuide,
    category: CraftCategory.farming,
    durationLabel: '4 min read',
    summary:
        'See how curved iron blades and split-bamboo winnowing trays work together in low-impact, zero-waste grain harvesting.',
    howItIsMade:
        'Village smiths draw out a crescent iron blade, file fine teeth along the inner curve, and burn a tang into a seasoned hardwood grip. Basketmakers split green bamboo into thin, flexible strips, weaving a tight twill floor with a raised cane rim.',
    howItIsUsed:
        'Harvesters gather a handful of stalks with one hand and sweep the crescent sickle inward to slice cleanly near the base. After threshing, grain is poured onto the winnowing basket and tossed gently into a steady breeze so light chaff blows away while heavy kernels fall back.',
    craftsmanNote:
        'Both tools are designed to be repaired locally—a sickle can be re-serrated on a stone, and a bamboo rim re-lashed with fresh cane.',
    keyTakeaways: [
      'Serrated crescent blades gather and slice stalks in one motion without shattering grain.',
      'Split-bamboo winnowing fans separate light chaff using natural wind currents.',
      'Local bamboo and forged iron allow repair within the village itself.',
    ],
    relatedToolIds: ['crescent-sickle', 'winnowing-basket'],
  ),
  LearningMaterial(
    id: 'clay-and-hide-craft',
    title: 'Shaping Clay & Hide: Kick Wheels & Bone Awls',
    type: LearningMaterialType.workshopNote,
    category: CraftCategory.crafting,
    durationLabel: '5 min read',
    summary:
        'Discover how foot-powered flywheels throw symmetrical pottery and how carved bone awls stitch durable leather and basketry.',
    howItIsMade:
        'A potter’s kick wheel pairs a heavy carved stone or timber flywheel at the base with a vertical hardwood axle and a flat throwing head on top. Bone awls are shaped from dense antler or leg bone on sandstone slabs and polished smooth with leather.',
    howItIsUsed:
        'The potter kicks the lower flywheel to build steady rotational inertia, leaving both hands free to center wet clay and pull vessel walls upward. Leatherworkers press the tapered bone awl through hide or coiled willow to open clean stitch holes without severing fibers.',
    craftsmanNote:
        'A smooth, tapered bone awl parts hide fibers gently so the leather closes tightly around the sinew or linen thread afterward.',
    keyTakeaways: [
      'Heavy flywheels store kinetic energy for smooth, silent, electricity-free throwing.',
      'Bone awls part fibers rather than cutting them, creating stronger seams.',
      'Both tools rely on human rhythm and tactile feedback rather than gauges.',
    ],
    relatedToolIds: ['potters-kick-wheel', 'bone-stitching-awl'],
  ),
];
