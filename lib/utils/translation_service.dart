import 'game_enums.dart';

class TranslationService {
  // Simple cache for now
  static final Map<String, Map<String, String>> _cache = {};

  // Initialize with some default translations (mocking what we'd fetch or load)
  static Future<void> initialize() async {
    _cache['title_early_learners'] = {
      'en': 'Teddy Bear Adventure',
      'es': 'Aventura del Osito',
    };
    // ... we will populate this more fully or load from assets
  }

  // The method to get a string.
  // In a real app with DeepSeek, this would check cache, then if missing,
  // call the API to generate the translation, cache it, and return it.
  static String get(String key, String languageCode) {
    if (_cache.containsKey(key)) {
      return _cache[key]?[languageCode] ?? key;
    }
    // Fallback if not found (would call API here)
    return key; 
  }
  
  // Method to register a translation (e.g. from LevelData)
  static void register(String key, Map<String, String> translations) {
    _cache[key] = translations;
  }
}
