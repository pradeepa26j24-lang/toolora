import '../models/craft_category.dart';
import '../models/tool_usage_guide.dart';

/// Curated step-by-step guides for using selected traditional tools safely and correctly.
const List<ToolUsageGuide> kSeedUsageGuides = [
  ToolUsageGuide(
    toolId: 'kanna-plane',
    toolName: 'Japanese Kanna Plane',
    category: CraftCategory.woodworking,
    safetyChecklist: [
      'Secure the workpiece firmly against a bench stop or planing beam.',
      'Check that the wooden dai (block) has no loose cracks around the throat.',
      'Keep both hands on the wooden body—never near the sole throat.',
    ],
    steps: [
      UsageGuideStep(
        title: 'Inspect & Seat the Blade',
        instruction:
            'Hold the kanna upside down at eye level to verify the blade edge projects evenly by a hair’s breadth and sits parallel to the sole.',
        safetyTip:
            'Tap only the wooden block or the top iron with a wooden mallet—never test sharpness with a bare finger.',
        commonMistake:
            'Setting the blade too deep, which causes chatter and sudden catching on wood grain.',
      ),
      UsageGuideStep(
        title: 'Position Your Stance',
        instruction:
            'Stand square behind the secured timber with feet shoulder-width apart and both hands gripping the sides of the oak block.',
        safetyTip:
            'Ensure your pull path is clear so your elbows or knuckles cannot strike nearby clamps.',
        commonMistake:
            'Leaning off-balance and pulling purely with arm strength instead of steady core weight.',
      ),
      UsageGuideStep(
        title: 'Execute a Smooth Pull Stroke',
        instruction:
            'Apply light downward pressure at the toe as you start, then shift weight evenly across the sole as you pull smoothly toward your body.',
        safetyTip:
            'Keep thumbs curled safely above the block cheeks throughout the stroke.',
        commonMistake:
            'Dropping the heel at the end of the board, which rounds over the timber edge.',
      ),
      UsageGuideStep(
        title: 'Clear Shavings & Retract Edge',
        instruction:
            'Brush curled shavings away from the throat with a soft brush and tap the top rear of the block to retract the blade before setting it down.',
        safetyTip:
            'Always lay the plane on its side or retract the blade before storing.',
        commonMistake:
            'Resting an exposed cutting edge directly on a workbench.',
      ),
    ],
    aftercareNote:
        'Wipe the steel iron with a drop of camellia oil and store in a dry, shaded cabinet away from direct heat.',
  ),
  ToolUsageGuide(
    toolId: 'crescent-sickle',
    toolName: 'Crescent Harvest Sickle',
    category: CraftCategory.farming,
    safetyChecklist: [
      'Wear sturdy closed-toe footwear and fitted work gloves.',
      'Check that the iron tang is tight inside the hardwood ferrule.',
      'Confirm nearby helpers are outside your sweeping arm radius.',
    ],
    steps: [
      UsageGuideStep(
        title: 'Gather Stalks Above the Cut Line',
        instruction:
            'With your non-dominant hand, gather a comfortable bundle of grain stalks well above the intended cutting height.',
        safetyTip:
            'Always keep your holding hand higher than the blade path and thumb tucked behind the bundle.',
        commonMistake:
            'Gripping stalks too low near the ground where the curved tip enters.',
      ),
      UsageGuideStep(
        title: 'Hook & Draw Inward',
        instruction:
            'Place the inner curved edge behind the bundle and draw the sickle smoothly across the stems at a slight upward angle.',
        safetyTip:
            'Use controlled wrist draw rather than a wild swinging chop.',
        commonMistake:
            'Hacking downward into soil or stones, which dulls the edge and can deflect the blade.',
      ),
      UsageGuideStep(
        title: 'Lay Cut Bundles Clear',
        instruction:
            'Place harvested stalks neatly to one side before stepping forward so your footing stays clear and visible.',
        safetyTip:
            'Point the blade tip away from your legs whenever pausing to tie sheaves.',
        commonMistake:
            'Leaving an uncovered sickle hidden beneath cut straw on the ground.',
      ),
    ],
    aftercareNote:
        'Clean sap and soil from the blade with a dry cloth, lightly oil the iron, and fit a wooden or leather edge guard.',
  ),
  ToolUsageGuide(
    toolId: 'molcajete-mortar',
    toolName: 'Volcanic Stone Molcajete',
    category: CraftCategory.cooking,
    safetyChecklist: [
      'Place the molcajete on a flat, non-slip counter or folded damp cloth.',
      'Verify the basalt bowl has been seasoned to remove loose volcanic grit.',
      'Use a dry grip on the tejolote pestle to prevent slipping.',
    ],
    steps: [
      UsageGuideStep(
        title: 'Stabilize the Tripod Base',
        instruction:
            'Set all three stone legs squarely on a level surface so the bowl cannot rock during heavy grinding.',
        safetyTip:
            'Hold the rim steady with your free hand well above the grinding cavity.',
        commonMistake:
            'Grinding near the edge of an uneven table where the heavy stone could tip.',
      ),
      UsageGuideStep(
        title: 'Crush Coarse Aromatics First',
        instruction:
            'Add salt, garlic, or toasted spices first and press the tejolote against the textured wall in circular grinding motions.',
        safetyTip:
            'Avoid violent vertical hammering, which can chip basalt or splash hot chilies into your eyes.',
        commonMistake:
            'Adding watery ingredients too early before aromatics are broken down into a paste.',
      ),
      UsageGuideStep(
        title: 'Fold & Grind Soft Ingredients',
        instruction:
            'Add roasted tomatoes or chilies gradually, rocking the pestle to crush skins and seeds evenly against the stone pores.',
        safetyTip:
            'Wash hands thoroughly after handling hot chilies before touching your face.',
        commonMistake:
            'Overfilling the bowl past two-thirds capacity.',
      ),
    ],
    aftercareNote:
        'Scrub with warm water and a stiff natural-bristle brush only—never dish soap—and air-dry completely.',
  ),
  ToolUsageGuide(
    toolId: 'charcoal-forge-bellows',
    toolName: 'Double-Chamber Forge Bellows',
    category: CraftCategory.metalwork,
    safetyChecklist: [
      'Work in a well-ventilated open or hooded smithy.',
      'Wear heat-resistant apron, leather gloves, and eye protection.',
      'Inspect the clay tuyere and wooden seams for leaks before lighting charcoal.',
    ],
    steps: [
      UsageGuideStep(
        title: 'Build & Ignite the Charcoal Bed',
        instruction:
            'Mound dry hardwood charcoal over kindling directly in front of the clay tuyere nozzle and ignite before pumping.',
        safetyTip:
            'Keep flammable rags and solvents well outside the spark zone.',
        commonMistake:
            'Pumping violently on cold charcoal, which scatters burning embers.',
      ),
      UsageGuideStep(
        title: 'Pump in Steady, Rhythmic Strokes',
        instruction:
            'Pull and push the bellows handle smoothly to maintain a continuous, gentle stream of air through the twin chambers.',
        safetyTip:
            'Stand to the side of the hearth opening, never leaning directly over rising heat.',
        commonMistake:
            'Slamming the piston against the end stops, which loosens leather flapper seals.',
      ),
      UsageGuideStep(
        title: 'Read Flame Color & Ease Airflow',
        instruction:
            'Slow the stroke cadence once the iron reaches a bright orange glow so the metal heats evenly without burning.',
        safetyTip:
            'Close the air intake or let embers burn down safely before leaving the forge.',
        commonMistake:
            'Leaving unmonitored hot charcoal unattended.',
      ),
    ],
    aftercareNote:
        'Clear cool ash from the tuyere mouth and condition leather seals annually with tallow or beeswax.',
  ),
];
