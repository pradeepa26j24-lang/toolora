import '../models/craft_category.dart';
import '../models/learning_material.dart';

/// Curated offline learning guides for traditional crafts and tools.
const List<LearningMaterial> kSeedLearningMaterials = [
  LearningMaterial(
    id: 'pull-plane-joinery',
    title: 'Why Pulling Planes Create Mirror-Smooth Timber',
    type: LearningMaterialType.workshopNote,
    category: CraftCategory.woodworking,
    durationLabel: '6 min read',
    summary:
        'Explore how Edo-period carpenters tuned wooden kanna blocks and laminated steel irons to shear wood fibers cleanly without sandpaper.',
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
    keyTakeaways: [
      'Serrated crescent blades gather and slice stalks in one motion without shattering grain.',
      'Split-bamboo winnowing fans separate light chaff using natural wind currents.',
      'Local bamboo and forged iron allow repair within the village itself.',
    ],
    relatedToolIds: ['crescent-sickle', 'winnowing-basket'],
  ),
];
