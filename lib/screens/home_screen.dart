import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:audioplayers/audioplayers.dart';

import '../utils/app_localizations.dart';
import '../utils/google_fonts.dart';
import 'pathway_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(Locale)? onLanguageChanged;

  const HomeScreen({super.key, this.onLanguageChanged});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _soundEnabled = true;

  String get _currentLanguage => Localizations.localeOf(context).languageCode;

  @override
  void initState() {
    super.initState();
    _playBackgroundMusic();
  }

  Future<void> _playBackgroundMusic() async {
    if (_soundEnabled) {
      try {
        await _audioPlayer.play(AssetSource('sounds/background_music.mp3'));
        await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      } catch (e) {
        // Handle audio error gracefully.
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6B46C1),
              Color(0xFF8B5CF6),
              Color(0xFFA78BFA),
              Color(0xFFC4B5FD),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildLanguageButton('en', '🇺🇸'),
                            _buildLanguageButton('es', '🇪🇸'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  Text(
                    localizations.gameTitle,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          offset: const Offset(3, 3),
                          blurRadius: 6,
                          color: Colors.black.withOpacity(0.35),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
                  const SizedBox(height: 16),
                  Text(
                    localizations.isEnglish
                        ? 'Choose an age group first. Each path only shows games that best fit that learner.'
                        : 'Elige primero un grupo de edad. Cada ruta solo muestra juegos que mejor se ajustan a ese niño.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.comicNeue(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white.withOpacity(0.92),
                    ),
                  ).animate().fadeIn(delay: 250.ms, duration: 700.ms),
                  const SizedBox(height: 34),
                  _buildAgeGroupCard(
                    ageGroup: '3-5',
                    emoji: '🐞',
                    title: localizations.isEnglish ? 'Ages 3-5' : 'Edades 3-5',
                    description: localizations.isEnglish
                        ? 'Perfect for first taps, matching, big-or-small choices, and simple size order.'
                        : 'Perfecto para primeros toques, emparejar, elegir grande o pequeño y ordenar tamaños.',
                    color: const Color(0xFF43A047),
                    tags: localizations.isEnglish
                        ? ['Match', 'Big or Small', 'Size Order']
                        : ['Emparejar', 'Grande o pequeño', 'Ordenar tamaños'],
                  ).animate().scale(delay: 450.ms, duration: 450.ms),
                  const SizedBox(height: 18),
                  _buildAgeGroupCard(
                    ageGroup: '6-8',
                    emoji: '🌲',
                    title: localizations.isEnglish ? 'Ages 6-8' : 'Edades 6-8',
                    description: localizations.isEnglish
                        ? 'Best for growing learners ready for meters, feet, yards, and stronger practice rounds.'
                        : 'Ideal para quienes ya están listos para metros, pies, yardas y rondas de práctica más fuertes.',
                    color: const Color(0xFF1E88E5),
                    tags: localizations.isEnglish
                        ? ['Forest Match', 'Labs', 'Medium Units']
                        : ['Bosque', 'Laboratorios', 'Unidades medianas'],
                  ).animate().scale(delay: 650.ms, duration: 450.ms),
                  const SizedBox(height: 18),
                  _buildAgeGroupCard(
                    ageGroup: '9-12',
                    emoji: '🚀',
                    title: localizations.isEnglish ? 'Ages 9-12' : 'Edades 9-12',
                    description: localizations.isEnglish
                        ? 'Built for advanced play with longer distances, mixed mastery, and bigger challenges.'
                        : 'Hecho para juego avanzado con distancias largas, dominio mixto y retos más grandes.',
                    color: const Color(0xFF5E35B1),
                    tags: localizations.isEnglish
                        ? ['Galaxy Quest', 'Big Distances', 'Mastery']
                        : ['Galaxia', 'Grandes distancias', 'Dominio'],
                  ).animate().scale(delay: 850.ms, duration: 450.ms),
                  const SizedBox(height: 28),
                  _buildSettingsButton(localizations),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageButton(String languageCode, String flag) {
    final isSelected = _currentLanguage == languageCode;

    return GestureDetector(
      onTap: () => _changeLanguage(languageCode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          flag,
          style: TextStyle(
            fontSize: 20,
            color: isSelected ? Colors.blue : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildAgeGroupCard({
    required String ageGroup,
    required String emoji,
    required String title,
    required String description,
    required Color color,
    required List<String> tags,
  }) {
    return GestureDetector(
      onTap: () => _navigateToPathway(ageGroup),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color, color.withOpacity(0.72)],
          ),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.28),
              blurRadius: 12,
              spreadRadius: 1,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 34)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.fredoka(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: GoogleFonts.comicNeue(
                color: Colors.white.withOpacity(0.95),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: Colors.white.withOpacity(0.28)),
                      ),
                      child: Text(
                        tag,
                        style: GoogleFonts.fredoka(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsButton(AppLocalizations localizations) {
    return GestureDetector(
      onTap: _navigateToSettings,
      child: Container(
        width: double.infinity,
        height: 70,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF8B5CF6), Color(0xFF6B46C1)],
          ),
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.settings, color: Colors.white, size: 30),
            const SizedBox(width: 15),
            Text(
              localizations.settingsButton,
              style: GoogleFonts.fredoka(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _changeLanguage(String languageCode) {
    final locale = Locale(languageCode, '');
    widget.onLanguageChanged?.call(locale);
    setState(() {});
  }

  void _navigateToPathway(String ageGroup) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PathwayScreen(
          ageGroup: ageGroup,
          onLanguageChanged: widget.onLanguageChanged,
        ),
      ),
    );
  }

  void _navigateToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(onLanguageChanged: widget.onLanguageChanged),
      ),
    );
  }
}
