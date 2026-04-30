import 'package:audioplayers/audioplayers.dart';

class TtsHelper {
  static final AudioPlayer _audioPlayer = AudioPlayer();
  static bool _isSpeaking = false;

  static List<String> _chunkText(String text, int maxLength) {
    final chunks = <String>[];
    // Split by punctuation first to make pauses sound natural
    final sentences = text.split(RegExp(r'(?<=[.!?\n])\s+'));
    
    for (var sentence in sentences) {
      sentence = sentence.trim();
      if (sentence.isEmpty) continue;
      
      if (sentence.length <= maxLength) {
        chunks.add(sentence);
      } else {
        // If sentence is too long, split by words
        final words = sentence.split(RegExp(r'\s+'));
        var currentChunk = '';
        for (final word in words) {
          if ((currentChunk.length + word.length + 1) > maxLength) {
            if (currentChunk.isNotEmpty) chunks.add(currentChunk.trim());
            currentChunk = word;
          } else {
            currentChunk += (currentChunk.isEmpty ? '' : ' ') + word;
          }
        }
        if (currentChunk.isNotEmpty) chunks.add(currentChunk.trim());
      }
    }
    return chunks;
  }

  static Future<void> speak(String text, {String? language}) async {
    if (_isSpeaking || text.trim().isEmpty) return;
    
    try {
      _isSpeaking = true;
      final langCode = language == 'es' ? 'es' : 'en';
      
      final chunks = _chunkText(text, 180);
      
      for (final chunk in chunks) {
        if (!_isSpeaking) break; // Allow stopping between chunks
        
        final encodedText = Uri.encodeComponent(chunk);
        final url = 'https://translate.google.com/translate_tts?ie=UTF-8&client=tw-ob&q=$encodedText&tl=$langCode';
        
        await _audioPlayer.play(UrlSource(url));
        await _audioPlayer.onPlayerComplete.first;
      }
    } catch (e) {
      // Silently fail if network is down or URL fails
    } finally {
      _isSpeaking = false;
    }
  }
}

