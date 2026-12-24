import '../models/daily_learning_card.dart';

/// Curated daily learning cards pairing one traditional tool with a fact and short description.
const List<DailyLearningCard> kSeedDailyCards = [
  DailyLearningCard(
    id: 'daily-kanna',
    toolId: 'kanna-plane',
    shortDescription:
        'A traditional Japanese wooden smoothing plane pulled toward the carpenter rather than pushed away.',
    interestingFact:
        'Master joiners tune a kanna to shave cedar ribbons thinner than 10 microns—less than a sixth the width of a human hair.',
  ),
  DailyLearningCard(
    id: 'daily-molcajete',
    toolId: 'molcajete-mortar',
    shortDescription:
        'A three-legged volcanic basalt mortar and pestle used across Mesoamerica to crush chilies, spices, and maize.',
    interestingFact:
        'Because basalt is naturally porous, a well-seasoned molcajete is passed down through generations and never washed with soap.',
  ),
  DailyLearningCard(
    id: 'daily-backstrap-loom',
    toolId: 'backstrap-loom',
    shortDescription:
        'A portable weaving loom anchored between a post and the weaver’s waist for creating patterned textiles.',
    interestingFact:
        'With zero mechanical gears, the weaver adjusts warp tension instantaneously simply by leaning slightly forward or back.',
  ),
  DailyLearningCard(
    id: 'daily-tagine',
    toolId: 'clay-tagine',
    shortDescription:
        'A conical North African earthenware pot engineered for slow-simmered hearth cooking with minimal water.',
    interestingFact:
        'Its tall cone acts as a natural condenser, trapping rising steam and returning moisture droplets back into the stew.',
  ),
  DailyLearningCard(
    id: 'daily-winnowing-basket',
    toolId: 'winnowing-basket',
    shortDescription:
        'A shallow split-bamboo tray used to separate harvested grain kernels from lighter chaff in a natural breeze.',
    interestingFact:
        'In many South Asian harvest traditions, the woven soop doubles as a ceremonial tray during weddings and seasonal festivals.',
  ),
  DailyLearningCard(
    id: 'daily-forge-bellows',
    toolId: 'charcoal-forge-bellows',
    shortDescription:
        'A hand-operated double-chamber wooden air pump that feeds steady oxygen into a blacksmith’s charcoal bed.',
    interestingFact:
        'Unlike single bag bellows, a Japanese piston fuigo pushes air continuously on both the forward pull and backward push.',
  ),
];

/// Returns the deterministic card index for [date].
int dailyCardIndexForDate(DateTime date) {
  final dayNumber = DateTime(date.year, date.month, date.day)
      .difference(DateTime(2026, 1, 1))
      .inDays;
  return dayNumber.abs() % kSeedDailyCards.length;
}
