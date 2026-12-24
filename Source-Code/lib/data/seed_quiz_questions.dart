import '../models/craft_category.dart';
import '../models/quiz_question.dart';

/// Curated offline quiz questions on traditional tools and cultural heritage.
const List<QuizQuestion> kSeedQuizQuestions = [
  QuizQuestion(
    id: 'q-kanna-stroke',
    prompt:
        'How is the traditional Japanese Kanna woodworking plane operated compared to Western planes?',
    options: [
      'Pulled smoothly toward the craftsperson',
      'Pushed away with short choppy strokes',
      'Rotated in circles like a compass',
      'Struck with a hammer on every pass',
    ],
    correctIndex: 0,
    explanation:
        'The kanna is pulled toward the body, engaging core posture to shear wood fibers cleanly and leave a water-repellent surface.',
    category: CraftCategory.woodworking,
    relatedToolId: 'kanna-plane',
  ),
  QuizQuestion(
    id: 'q-molcajete-material',
    prompt:
        'Which natural stone is traditionally carved into a Mesoamerican molcajete mortar?',
    options: [
      'Polished white marble',
      'Vesicular volcanic basalt',
      'Soft soapstone',
      'Sandstone shale',
    ],
    correctIndex: 1,
    explanation:
        'Porous vesicular basalt withstands heavy grinding and seasons over decades, adding subtle mineral depth to salsas and spices.',
    category: CraftCategory.cooking,
    relatedToolId: 'molcajete-mortar',
  ),
  QuizQuestion(
    id: 'q-backstrap-tension',
    prompt:
        'What controls the warp tension on an Andean or Mesoamerican backstrap loom?',
    options: [
      'Cast-iron counterweights',
      'Foot pedals beneath a bench',
      'The weaver leaning forward or backward',
      'A hand-cranked ratcheting gear',
    ],
    correctIndex: 2,
    explanation:
        'Anchored between a post and the weaver’s waist, the backstrap loom lets the weaver adjust warp tension dynamically through posture.',
    category: CraftCategory.weaving,
    relatedToolId: 'backstrap-loom',
  ),
  QuizQuestion(
    id: 'q-tagine-lid',
    prompt:
        'Why does a North African earthenware tagine have a tall conical lid?',
    options: [
      'To stack multiple pots inside a kiln',
      'To trap rising steam and return moisture to the stew',
      'To vent all steam rapidly like a chimney',
      'To measure exact grain volume',
    ],
    correctIndex: 1,
    explanation:
        'Designed for arid climates, the conical lid condenses rising steam along its cooler walls and gently bastes the food below.',
    category: CraftCategory.cooking,
    relatedToolId: 'clay-tagine',
  ),
  QuizQuestion(
    id: 'q-winnowing-purpose',
    prompt:
        'What is the primary purpose of a woven bamboo winnowing basket (soop)?',
    options: [
      'Separating light chaff from heavy grain using a breeze',
      'Pressing olive oil from crushed pulp',
      'Smelting iron ore in a hearth',
      'Stretching tanned leather hides',
    ],
    correctIndex: 0,
    explanation:
        'Tossing threshed grain on a shallow bamboo winnowing tray lets wind carry away light chaff while heavy kernels fall back.',
    category: CraftCategory.farming,
    relatedToolId: 'winnowing-basket',
  ),
  QuizQuestion(
    id: 'q-fuigo-bellows',
    prompt:
        'What advantage does a double-chamber Japanese fuigo forge bellows provide?',
    options: [
      'It cools hot steel instantly in water',
      'It delivers continuous airflow on both push and pull strokes',
      'It grinds charcoal into fine powder',
      'It stamps decorative hallmarks onto silver',
    ],
    correctIndex: 1,
    explanation:
        'Twin flapper valves inside the cedar piston box feed steady oxygen to the charcoal bed without interruption.',
    category: CraftCategory.metalwork,
    relatedToolId: 'charcoal-forge-bellows',
  ),
];
