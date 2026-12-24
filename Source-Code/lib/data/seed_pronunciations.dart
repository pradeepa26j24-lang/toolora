import '../models/craft_category.dart';

/// A regional craft term with phonetic pronunciation and cultural definition.
class RegionalTerm {
  const RegionalTerm({
    required this.term,
    required this.phoneticGuide,
    required this.languageOrigin,
    required this.category,
    required this.meaning,
  });

  final String term;
  final String phoneticGuide;
  final String languageOrigin;
  final CraftCategory category;
  final String meaning;
}

/// Curated regional terminology glossary with phonetic pronunciation guides.
const List<RegionalTerm> kSeedRegionalTerms = [
  RegionalTerm(
    term: '鉋 (Kanna)',
    phoneticGuide: 'KAHN-nah',
    languageOrigin: 'Japanese',
    category: CraftCategory.woodworking,
    meaning:
        'Traditional wooden-bodied smoothing plane pulled toward the craftsperson.',
  ),
  RegionalTerm(
    term: '台 (Dai)',
    phoneticGuide: 'DAI',
    languageOrigin: 'Japanese',
    category: CraftCategory.woodworking,
    meaning:
        'Quarter-sawn white oak block that houses and supports the kanna blade.',
  ),
  RegionalTerm(
    term: 'Molcaxitl / Molcajete',
    phoneticGuide: 'mohl-kah-HEH-teh',
    languageOrigin: 'Nahuatl · Mexican Spanish',
    category: CraftCategory.cooking,
    meaning:
        'Three-legged volcanic basalt mortar used to crush chilies, spices, and maize.',
  ),
  RegionalTerm(
    term: 'Tejolote',
    phoneticGuide: 'teh-hoh-LOH-teh',
    languageOrigin: 'Nahuatl · Mexican Spanish',
    category: CraftCategory.cooking,
    meaning:
        'Cylindrical basalt pestle paired with a molcajete for grinding.',
  ),
  RegionalTerm(
    term: 'الطاجين (Tajine)',
    phoneticGuide: 'tah-JEEN',
    languageOrigin: 'Arabic · Amazigh',
    category: CraftCategory.cooking,
    meaning:
        'Conical earthenware cooking pot that condenses steam back into slow-simmered stews.',
  ),
  RegionalTerm(
    term: 'Telar de Cintura',
    phoneticGuide: 'teh-LAR deh seen-TOO-rah',
    languageOrigin: 'Spanish · Mesoamerican & Andean',
    category: CraftCategory.weaving,
    meaning:
        'Portable backstrap loom anchored between a post and the weaver’s waist.',
  ),
  RegionalTerm(
    term: '鞴 (Fuigo)',
    phoneticGuide: 'FWEE-goh',
    languageOrigin: 'Japanese',
    category: CraftCategory.metalwork,
    meaning:
        'Double-chamber wooden piston bellows delivering continuous air to a charcoal forge.',
  ),
  RegionalTerm(
    term: 'सूप (Soop)',
    phoneticGuide: 'SOOP',
    languageOrigin: 'Hindi · South Asian',
    category: CraftCategory.farming,
    meaning:
        'Woven split-bamboo winnowing tray used to separate chaff from grain.',
  ),
];
