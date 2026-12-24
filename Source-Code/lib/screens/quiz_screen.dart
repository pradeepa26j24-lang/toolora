import 'package:flutter/material.dart';

import '../data/seed_quiz_questions.dart';
import '../data/seed_tools.dart';
import '../models/quiz_question.dart';
import '../state/saved_collections_controller.dart';
import '../theme/heritage_colors.dart';
import '../widgets/heritage_badge.dart';
import 'tool_detail_screen.dart';

/// Interactive cultural heritage quiz testing knowledge of traditional tools.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  int? _selectedOptionIndex;
  int _score = 0;
  bool _completed = false;

  QuizQuestion get _question => kSeedQuizQuestions[_questionIndex];

  void _selectOption(int index) {
    if (_selectedOptionIndex != null) return;
    final isCorrect = index == _question.correctIndex;
    setState(() {
      _selectedOptionIndex = index;
      if (isCorrect) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex < kSeedQuizQuestions.length - 1) {
      setState(() {
        _questionIndex++;
        _selectedOptionIndex = null;
      });
    } else {
      SavedCollectionsScope.maybeOf(context)?.recordQuizScore(_score);
      setState(() => _completed = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _questionIndex = 0;
      _selectedOptionIndex = null;
      _score = 0;
      _completed = false;
    });
  }

  void _openRelatedTool() {
    final tool = kSeedTools
        .where((t) => t.id == _question.relatedToolId)
        .firstOrNull;
    if (tool == null) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ToolDetailScreen(tool: tool),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    if (_completed) {
      final total = kSeedQuizQuestions.length;
      final bestScore =
          SavedCollectionsScope.maybeOf(context)?.bestQuizScore ?? _score;
      final rank = switch (_score) {
        >= 5 => 'Master Heritage Artisan',
        >= 3 => 'Craft Traditions Scholar',
        _ => 'Apprentice Explorer',
      };

      return Scaffold(
        appBar: AppBar(title: const Text('Heritage Quiz')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        size: 36,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      rank,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You scored $_score out of $total',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Best Score: $bestScore / $total',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _restartQuiz,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Play Again'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Back to Explore'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = _question;
    final answered = _selectedOptionIndex != null;
    final accent = question.category.accentColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heritage Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Row(
            children: [
              HeritageBadge(
                label:
                    'Question ${_questionIndex + 1} of ${kSeedQuizQuestions.length}',
                icon: Icons.quiz_outlined,
                color: accent,
              ),
              const Spacer(),
              HeritageBadge(
                label: question.category.label,
                icon: question.category.icon,
                color: scheme.secondary,
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: (_questionIndex + 1) / kSeedQuizQuestions.length,
            borderRadius: BorderRadius.circular(6),
            color: accent,
            backgroundColor: accent.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                question.prompt,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...question.options.asMap().entries.map((entry) {
            final idx = entry.key;
            final optionText = entry.value;
            final isSelected = _selectedOptionIndex == idx;
            final isCorrect = idx == question.correctIndex;

            Color? borderColor;
            Color? fillColor;
            IconData? trailingIcon;

            if (answered) {
              if (isCorrect) {
                borderColor = HeritageColors.farmingGreen;
                fillColor = HeritageColors.farmingGreen.withValues(alpha: 0.14);
                trailingIcon = Icons.check_circle_rounded;
              } else if (isSelected) {
                borderColor = scheme.error;
                fillColor = scheme.errorContainer.withValues(alpha: 0.45);
                trailingIcon = Icons.cancel_rounded;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _selectOption(idx),
                borderRadius: BorderRadius.circular(14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: fillColor ?? theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: borderColor ?? scheme.outline,
                      width: borderColor != null ? 1.6 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: scheme.surfaceContainerHighest,
                        child: Text(
                          String.fromCharCode(65 + idx),
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          optionText,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (trailingIcon != null)
                        Icon(
                          trailingIcon,
                          color: isCorrect
                              ? HeritageColors.farmingGreen
                              : scheme.error,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (answered) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.tertiaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: scheme.tertiary.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded,
                          size: 18, color: scheme.tertiary),
                      const SizedBox(width: 6),
                      Text(
                        'Cultural Insight',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    question.explanation,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: _openRelatedTool,
                    icon: const Icon(Icons.menu_book_rounded, size: 16),
                    label: const Text('Explore This Tool'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _nextQuestion,
                icon: Icon(
                  _questionIndex < kSeedQuizQuestions.length - 1
                      ? Icons.arrow_forward_rounded
                      : Icons.flag_rounded,
                ),
                label: Text(
                  _questionIndex < kSeedQuizQuestions.length - 1
                      ? 'Next Question'
                      : 'See Results',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
