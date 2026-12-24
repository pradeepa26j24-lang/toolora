import 'dart:async';

import 'package:flutter/material.dart';

import '../services/pronunciation_service.dart';

/// Interactive pronunciation pill with phonetic guide and audio playback cue.
class PronunciationButton extends StatefulWidget {
  const PronunciationButton({
    super.key,
    required this.term,
    required this.phoneticGuide,
    this.languageOrigin,
    this.compact = false,
  });

  final String term;
  final String phoneticGuide;
  final String? languageOrigin;
  final bool compact;

  @override
  State<PronunciationButton> createState() => _PronunciationButtonState();
}

class _PronunciationButtonState extends State<PronunciationButton> {
  static const PronunciationService _service = PronunciationService();
  bool _isPlaying = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _handlePlay() async {
    if (_isPlaying) return;
    setState(() => _isPlaying = true);
    await _service.playPronunciation(widget.term, widget.phoneticGuide);

    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _isPlaying = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: 'Pronounce ${widget.term}, ${widget.phoneticGuide}',
      child: InkWell(
        onTap: _handlePlay,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 10 : 14,
            vertical: widget.compact ? 8 : 10,
          ),
          decoration: BoxDecoration(
            color: _isPlaying
                ? scheme.primaryContainer
                : scheme.surfaceContainerHighest.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isPlaying ? scheme.primary : scheme.outline,
            ),
          ),
          child: Row(
            mainAxisSize: widget.compact ? MainAxisSize.min : MainAxisSize.max,
            children: [
              Icon(
                _isPlaying
                    ? Icons.graphic_eq_rounded
                    : Icons.volume_up_rounded,
                size: 19,
                color: _isPlaying ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _isPlaying
                          ? 'Playing: /${widget.phoneticGuide}/'
                          : '/${widget.phoneticGuide}/',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _isPlaying ? scheme.primary : scheme.onSurface,
                      ),
                    ),
                    if (widget.languageOrigin != null && !widget.compact)
                      Text(
                        widget.languageOrigin!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (!widget.compact) ...[
                const SizedBox(width: 8),
                Text(
                  _isPlaying ? 'Playing' : 'Listen',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
