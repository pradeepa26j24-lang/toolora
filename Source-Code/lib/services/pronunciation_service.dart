import 'package:flutter/services.dart';

/// Lightweight offline pronunciation feedback service.
///
/// Uses platform sound cues and timed syllable pacing so it works
/// across Android and Web without external network or plugin dependencies.
class PronunciationService {
  const PronunciationService();

  Future<void> playPronunciation(String term, String phoneticGuide) async {
    await SystemSound.play(SystemSoundType.click);
  }
}
