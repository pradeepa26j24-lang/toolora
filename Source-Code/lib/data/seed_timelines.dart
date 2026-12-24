import '../models/craft_category.dart';
import '../models/tool_timeline.dart';

/// Curated historical development timelines for selected traditional tools.
const List<ToolEvolutionTimeline> kSeedTimelines = [
  ToolEvolutionTimeline(
    toolId: 'kanna-plane',
    toolName: 'Japanese Kanna Plane',
    category: CraftCategory.woodworking,
    spanLabel: 'Heian Period – Present',
    milestones: [
      ToolTimelineMilestone(
        eraLabel: 'Heian Period (794–1185)',
        title: 'Yariganna Spear-Shaped Scraper',
        region: 'Kyoto & Nara, Japan',
        innovation:
            'Carpenters smoothed cedar planks using a long-handled, leaf-shaped iron blade drawn across timber without a wooden block.',
        materialsShift: 'Hand-forged bloomery iron & cypress shaft',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Muromachi Period (1336–1573)',
        title: 'Introduction of Block-Bodied Planes',
        region: 'Port & Temple Guilds',
        innovation:
            'Wooden sole blocks began stabilizing the iron blade, allowing consistent depth of cut on architectural beams.',
        materialsShift: 'Seasoned oak block & single-steel iron',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Edo Period (1603–1868)',
        title: 'Pull-Stroke Kanna & Chipbreaker',
        region: 'Edo & Osaka',
        innovation:
            'Refined pull ergonomics and the addition of a secondary chipbreaker (ura-gane) eliminated tear-out on figured grain.',
        materialsShift: 'Quarter-sawn white oak & laminated carbon steel',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Modern Craft',
        title: 'Ultra-Thin Shaving & Joinery Revival',
        region: 'Sanjo & Miki Workshops',
        innovation:
            'Master blacksmiths and joiners preserve microns-thin finishing, leaving surfaces water-repellent without sandpaper.',
        materialsShift: 'White/Blue paper steel laminated to wrought iron',
      ),
    ],
  ),
  ToolEvolutionTimeline(
    toolId: 'backstrap-loom',
    toolName: 'Backstrap Loom',
    category: CraftCategory.weaving,
    spanLabel: 'c. 1500 BCE – Present',
    milestones: [
      ToolTimelineMilestone(
        eraLabel: 'Formative Era (c. 1500 BCE)',
        title: 'Early Bast-Fiber Tension Frames',
        region: 'Andean Coast & Valleys',
        innovation:
            'Weavers anchored simple wooden lease rods to posts and used body weight to keep hand-spun warps taut.',
        materialsShift: 'Carved algarrobo wood & wild cotton',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Classic Maya (250–900 CE)',
        title: 'Supplementary-Weft Brocade',
        region: 'Mesoamerica',
        innovation:
            'Specialized bone picks and heddle rods enabled complex geometric and cosmological motifs woven directly into cloth.',
        materialsShift: 'Polished bone picks, hardwood battens & dyed cotton',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Colonial & Post-Classic',
        title: 'Coexistence with Treadle Looms',
        region: 'Highland Communities',
        innovation:
            'While European treadle looms produced yardage, the backstrap loom remained essential for four-selvedge ceremonial garments.',
        materialsShift: 'Natural cochineal, indigo & wool-cotton blends',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Living Heritage',
        title: 'Artisan Cooperatives & Cultural Identity',
        region: 'Guatemala, Mexico & Peru',
        innovation:
            'Master weavers pass down encoded regional patterns, keeping portable, zero-electricity textile artistry alive.',
        materialsShift: 'Heirloom cotton, natural dyes & hand-carved reeds',
      ),
    ],
  ),
  ToolEvolutionTimeline(
    toolId: 'molcajete-mortar',
    toolName: 'Volcanic Stone Molcajete',
    category: CraftCategory.cooking,
    spanLabel: 'Pre-Columbian – Present',
    milestones: [
      ToolTimelineMilestone(
        eraLabel: 'Early Mesoamerica',
        title: 'Flat Metates & Stone Grinding',
        region: 'Central & Southern Mexico',
        innovation:
            'Early stone grinders processed nixtamalized maize and wild seeds on flat or slightly dished basalt slabs.',
        materialsShift: 'Rough-hewn river & volcanic cobbles',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Aztec & Mixtec Eras',
        title: 'Tripod Basalt Molcaxitl',
        region: 'Basin of Mexico & Oaxaca',
        innovation:
            'Three carved legs stabilized the deep bowl over uneven hearth floors while a cylindrical tejolote crushed chilies and herbs.',
        materialsShift: 'Vesicular basalt carved with stone chisels',
      ),
      ToolTimelineMilestone(
        eraLabel: '16th–19th Century',
        title: 'Fusion of Old & New World Spices',
        region: 'Puebla & Michoacán',
        innovation:
            'Molcajetes adapted to grind both native chilies/tomatoes and introduced garlic, cumin, and toasted spices.',
        materialsShift: 'San Nicolás Obispo volcanic basalt',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Contemporary Kitchens',
        title: 'Heirloom Seasoning & Table Service',
        region: 'Mexico & Global Kitchens',
        innovation:
            'Prized for releasing essential oils through crushing rather than shearing, doubling as a heat-retaining serving vessel.',
        materialsShift: 'Hand-carved solid basalt',
      ),
    ],
  ),
  ToolEvolutionTimeline(
    toolId: 'charcoal-forge-bellows',
    toolName: 'Double-Chamber Forge Bellows',
    category: CraftCategory.metalwork,
    spanLabel: 'Iron Age – Present',
    milestones: [
      ToolTimelineMilestone(
        eraLabel: 'Early Iron Age',
        title: 'Clay Tuyeres & Bag Bellows',
        region: 'Sub-Saharan Africa & Eurasia',
        innovation:
            'Single-chamber skin bags pumped air intermittently through baked clay nozzles into charcoal bloomery furnaces.',
        materialsShift: 'Animal hide, reed tubes & fired clay',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Han Dynasty & East Asia',
        title: 'Double-Acting Piston Box (Fuigo)',
        region: 'China, Korea & Japan',
        innovation:
            'A rectangular wooden box with flapper valves delivered continuous airflow on both push and pull strokes.',
        materialsShift: 'Cedar boards, feather-lined piston & iron rod',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Medieval Guilds',
        title: 'Paired Great Bellows',
        region: 'Village & Urban Smithies',
        innovation:
            'Counterweighted twin chambers sustained white-hot forge welding temperatures for agricultural blades and armor.',
        materialsShift: 'Oak frames, oiled leather & brass fittings',
      ),
      ToolTimelineMilestone(
        eraLabel: 'Traditional Living Forges',
        title: 'Precision Thermal Control',
        region: 'Sakai, Seki & Heritage Smiths',
        innovation:
            'Bladesmiths still favor hand-pumped box bellows to read flame color and control carbon atmosphere intuitively.',
        materialsShift: 'Tight-grained cedar & pine charcoal fuel',
      ),
    ],
  ),
];
