import 'package:flutter/material.dart';

import '../data/seed_pronunciations.dart';
import '../data/seed_tools.dart';
import '../widgets/heritage_badge.dart';
import '../widgets/pronunciation_button.dart';

/// Regional terminology and tool-name pronunciation glossary screen.
class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final normalized = _query.trim().toLowerCase();

    final filteredTerms = kSeedRegionalTerms.where((entry) {
      if (normalized.isEmpty) return true;
      return entry.term.toLowerCase().contains(normalized) ||
          entry.languageOrigin.toLowerCase().contains(normalized) ||
          entry.meaning.toLowerCase().contains(normalized);
    }).toList();

    final filteredTools = kSeedTools.where((tool) {
      if (normalized.isEmpty) return true;
      return tool.name.toLowerCase().contains(normalized) ||
          tool.localName.toLowerCase().contains(normalized) ||
          tool.region.toLowerCase().contains(normalized);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pronunciation & Terms'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Regional Terminology & Pronunciation',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Tap Listen on any tool name or craft term to hear its phonetic cadence',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Filter terms, languages, or tools...',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: theme.cardTheme.color,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: scheme.outline),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: scheme.outline),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Regional Craft Terms',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...filteredTerms.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              entry.term,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          HeritageBadge(
                            label: entry.category.label,
                            color: entry.category.accentColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        entry.meaning,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      PronunciationButton(
                        term: entry.term,
                        phoneticGuide: entry.phoneticGuide,
                        languageOrigin: entry.languageOrigin,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Traditional Tool Names',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...filteredTools.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${tool.name} · ${tool.localName}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      PronunciationButton(
                        term: tool.localName,
                        phoneticGuide: tool.phoneticGuide,
                        languageOrigin: tool.languageOrigin,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
