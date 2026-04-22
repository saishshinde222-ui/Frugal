import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/level_data.dart';
import '../utils/app_localizations.dart';
import '../utils/google_fonts.dart';
import 'game_screen.dart';

class PathwayScreen extends StatefulWidget {
  final String ageGroup;
  final Function(Locale)? onLanguageChanged;
  
  const PathwayScreen({super.key, required this.ageGroup, this.onLanguageChanged});

  @override
  State<PathwayScreen> createState() => _PathwayScreenState();
}

class _PathwayScreenState extends State<PathwayScreen> with SingleTickerProviderStateMixin {
  int _unlockedLevelIndex = 0;
  late List<Offset> _levelPositions;
  late final AnimationController _mascotController;
  
  // Track progress: LevelID -> {learn: bool, game: bool}
  final Map<int, Map<String, bool>> _levelProgress = {};

  List<Level> get _visibleLevels =>
      LevelData.levels.where((level) => level.ageGroup == widget.ageGroup).toList();

  @override
  void initState() {
    super.initState();
    _mascotController = AnimationController(
      vsync: this,
      duration: 2.seconds,
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Calculate positions based on screen width to center the path
    final width = MediaQuery.of(context).size.width;
    final centerX = width / 2;
    // greater amplitude for zigzag
    final offset = width * 0.25; 
    
    final int totalLevels = _visibleLevels.length;
    _levelPositions = [];
    
    // Dynamic generation of zigzag path
    for (int i = 0; i < totalLevels; i++) {
        double dx;
        if (i % 2 == 0) {
            dx = centerX; // Center for even indices (0, 2, 4...) -> 1st, 3rd, 5th level etc
            // Actually let's make it zigzag: Center -> Left -> Right -> Left -> Right
            // 0: Center
            // 1: Left
            // 2: Right
            // 3: Left
            // 4: Right
            if (i > 0) {
                 dx = (i % 4 == 1) ? centerX - offset : centerX + offset;
                 if (i % 2 == 0) dx = centerX; // Keep even levels centered? Or full zigzag?
                 // Let's do full ZigZag for better flow: Center -> Left -> Center -> Right? 
                 // Previous hardcoded: Center, Left, Right, Left, Right, Center.
                 
                 // Let's try:
                 // 0: Center
                 // 1: Left
                 // 2: Center
                 // 3: Right
                 // 4: Center
                 // 5: Left ...
                 
                 int pattern = i % 4;
                 if (pattern == 0) dx = centerX;
                 else if (pattern == 1) dx = centerX - offset;
                 else if (pattern == 2) dx = centerX;
                 else dx = centerX + offset;
            }
        } else {
             // Odd indices
             int pattern = i % 4;
             if (pattern == 1) dx = centerX - offset;
             else dx = centerX + offset;
        }
        
        // Simpler ZigZag: 
        // 0: Center
        // 1: Left
        // 2: Right
        // 3: Left
        // 4: Right...
        
        if (i == 0) dx = centerX;
        else if (i % 2 != 0) dx = centerX - offset; // Odd = Left
        else dx = centerX + offset; // Even = Right
        
        // Vertical spacing
        double dy = 100.0 + (i * 180.0);
        
        _levelPositions.add(Offset(dx, dy));
    }
    
    // Safety check
    if (_levelPositions.isEmpty) {
        _levelPositions = [Offset(centerX, 100)];
    }
  }

  @override
  void dispose() {
    _mascotController.dispose();
    super.dispose();
  }

  Color _getWorldColor(int levelId) {
    final level = LevelData.getLevel(levelId);
    if (level.ageGroup == '3-5') return const Color(0xFF43A047);
    if (level.ageGroup == '6-8') return const Color(0xFF2196F3);
    return const Color(0xFF673AB7);
  }

  String _getAgeGroupTitle(AppLocalizations localizations) {
    switch (widget.ageGroup) {
      case '3-5':
        return localizations.isEnglish ? 'Ages 3-5' : 'Edades 3-5';
      case '6-8':
        return localizations.isEnglish ? 'Ages 6-8' : 'Edades 6-8';
      default:
        return localizations.isEnglish ? 'Ages 9-12' : 'Edades 9-12';
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final levels = _visibleLevels;
    final safeLevel = levels[_unlockedLevelIndex.clamp(0, levels.length - 1)];
    final currentWorldColor = _getWorldColor(safeLevel.id);

    return Scaffold(
      body: AnimatedContainer(
        duration: 1.seconds,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              currentWorldColor.withOpacity(0.8),
              currentWorldColor,
              currentWorldColor.withBlue(255).withOpacity(0.9), // Slight variation
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(localizations),
              Expanded(
                child: _buildMap(localizations),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations localizations) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  _getAgeGroupTitle(localizations),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.fredoka(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(offset: const Offset(2, 2), blurRadius: 4, color: Colors.black26),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  localizations.isEnglish ? 'Learning Adventure' : 'Aventura de Aprendizaje',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.comicNeue(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  String _getCurrentWorldTitle(AppLocalizations localizations) {
    final levels = _visibleLevels;
    final level = levels[_unlockedLevelIndex.clamp(0, levels.length - 1)];
    return localizations.isEnglish ? level.worldTitleEn : level.worldTitleEs;
  }

  IconData _getIconForLevel(String emoji) {
    switch (emoji) {
      case '🐜': return Icons.bug_report;
      case '🐞': return Icons.pest_control; // Ladybug
      case '🧸': return Icons.smart_toy;
      case '☀️': return Icons.wb_sunny;
      case '🧺': return Icons.lunch_dining;
      case '📏': return Icons.straighten; // Ruler (Lab)
      case '🌳': return Icons.park; // or Icons.nature
      case '🌲': return Icons.forest; // Pine
      case '🌻': return Icons.local_florist;
      case '🦊': return Icons.pets; // Fox
      case '🧪': return Icons.science; // Lab
      case '🚀': return Icons.rocket_launch;
      case '🪐': return Icons.public; // Planet
      case '🌍': return Icons.public;
      case '🎓': return Icons.school; // Graduation (Master)
      default: return Icons.star;
    }
  }

  Widget _buildMascot(Offset position) {
    return Positioned(
      left: position.dx - 40, 
      top: position.dy - 100, 
      child: IgnorePointer( // <--- THIS is crucial. Allow clicks to pass through the mascot.
        child: AnimatedBuilder(
          animation: _mascotController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, -10 * _mascotController.value),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
                    ),
                    child: Text(
                      'GO!', 
                      style: GoogleFonts.fredoka(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.orange),
                    ),
                  ),
                  const SizedBox(height: 4),
                  ClipPath(
                    clipper: _TriangleClipper(),
                    child: Container(color: Colors.white, width: 10, height: 8),
                  ),
                  const Icon(Icons.pets, size: 60, color: Colors.orange), 
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLevelNode(Level level, bool isUnlocked, bool isNext) {
    return GestureDetector(
      onTap: isUnlocked ? () => _startLevel(level) : null,
      behavior: HitTestBehavior.opaque, // <--- Ensure entire area is clickable
      child: Column(
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: isUnlocked ? Colors.white : Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
              border: Border.all(
                color: isNext ? Colors.yellow : Colors.white, 
                width: isNext ? 6 : 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: (isNext ? Colors.yellow : Colors.black).withOpacity(0.3), 
                  blurRadius: 15, 
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: isUnlocked 
                ? Icon(_getIconForLevel(level.icon), size: 45, color: _getWorldColor(level.id))
                : const Icon(Icons.lock, size: 40, color: Colors.grey),
            ),
          ).animate(target: isNext ? 1.0 : 0.0)
           .shimmer(duration: 2.seconds)
           .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 1.seconds, curve: Curves.easeInOut),
          
          const SizedBox(height: 10),
          SizedBox(
            width: 120,
            child: Text(
              AppLocalizations.of(context).isEnglish ? level.titleEn : level.titleEs,
              textAlign: TextAlign.center,
              style: GoogleFonts.fredoka(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [Shadow(blurRadius: 4, color: Colors.black26)],
              ),
            ),
            ),

          
          // Progress Indicators
          if (isUnlocked)
             Padding(
               padding: const EdgeInsets.only(top: 4),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   // Learn Indicator
                   if (_levelProgress[level.id]?['learn'] == true)
                     const Icon(Icons.menu_book, size: 16, color: Colors.blueAccent)
                   else
                     const Icon(Icons.check_box_outline_blank, size: 16, color: Colors.white30),
                     
                   const SizedBox(width: 4),
                   
                   // Game Indicator
                   if (_levelProgress[level.id]?['game'] == true)
                     const Icon(Icons.sports_esports, size: 16, color: Colors.orangeAccent)
                   else
                     const Icon(Icons.check_box_outline_blank, size: 16, color: Colors.white30),
                 ],
               ),
             ),
          
          if (_levelProgress[level.id]?['learn'] == true && _levelProgress[level.id]?['game'] == true)
              Container(
                 margin: const EdgeInsets.only(top: 4),
                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                 decoration: BoxDecoration(color: Colors.yellow, borderRadius: BorderRadius.circular(10)),
                 child: const Text("MASTERED", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
              ).animate().shimmer(duration: 2.seconds),
        ],
      ),
    );
  }

  void _startLevel(Level level) async {
    // Navigate to GameScreen and wait for result
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(levelId: level.id),
      ),
    );

    // If level returned valid result
    if (result != null && result is Map) {
       final bool learnDone = result['learn'] ?? false;
       final bool gameDone = result['game'] ?? false;
       
       setState(() {
         // Update progress
         _levelProgress[level.id] = {'learn': learnDone, 'game': gameDone};
         
         // Unlock next level only when BOTH sections are complete
         // Also check if we are at the current unlocked level
         final currentIndex = _visibleLevels.indexWhere((item) => item.id == level.id);
         if (learnDone && gameDone && currentIndex == _unlockedLevelIndex) {
           _unlockedLevelIndex = (_unlockedLevelIndex + 1).clamp(0, _visibleLevels.length - 1);
         }
       });
    }
  }
      
  Widget _buildMap(AppLocalizations localizations) {
    final levels = _visibleLevels;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            // World indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🌎 ', style: TextStyle(fontSize: 24)),
                  Text(
                    _getCurrentWorldTitle(localizations),
                    style: GoogleFonts.fredoka(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            
            // Map Area
            SizedBox(
              height: _levelPositions.last.dy + 150,
              width: double.infinity,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Background Decorations
                  CustomPaint(
                    size: Size(double.infinity, _levelPositions.last.dy + 150),
                    painter: MapBackgroundPainter(),
                  ),

                  // Connecting path
                  CustomPaint(
                    size: Size(double.infinity, _levelPositions.last.dy + 150),
                    painter: MapPathPainter(
                      levelPositions: _levelPositions,
                      unlockedLevel: _unlockedLevelIndex + 1,
                    ),
                  ),
                  
                  // Level Nodes
                  ...levels.asMap().entries.map((entry) {
                    final index = entry.key;
                    final level = entry.value;
                    final position = _levelPositions[index];
                    final isUnlocked = index <= _unlockedLevelIndex;
                    final isNext = index == _unlockedLevelIndex;
                    
                    return Positioned(
                      left: position.dx - 45,
                      top: position.dy - 45,
                      child: _buildLevelNode(level, isUnlocked, isNext),
                    );
                  }).toList(),
                  
                  // Progress Mascot
                  if (levels.isNotEmpty)
                    _buildMascot(_levelPositions[_unlockedLevelIndex.clamp(0, levels.length - 1)]),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class MapPathPainter extends CustomPainter {
  final List<Offset> levelPositions;
  final int unlockedLevel;

  MapPathPainter({required this.levelPositions, required this.unlockedLevel});

  @override
  void paint(Canvas canvas, Size size) {
    if (levelPositions.length < 2) return;

    final path = Path();
    path.moveTo(levelPositions[0].dx, levelPositions[0].dy);

    for (int i = 0; i < levelPositions.length - 1; i++) {
        final p1 = levelPositions[i];
        final p2 = levelPositions[i + 1];
        
        final cp1 = Offset(p1.dx, p1.dy + 80);
        final cp2 = Offset(p2.dx, p2.dy - 80);
        
        path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }

    // 1. Draw Shadow/Border
    final borderPaint = Paint()
      ..color = Colors.black.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 40.0
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, borderPaint);

    // 2. Draw Main Dirt Path
    final roadPaint = Paint()
      ..color = const Color(0xFFD7CCC8) // Light brown
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30.0
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, roadPaint);

    // 3. Draw Dashed Line (Optional - skipping for now to avoid import issues)
    /*
    final dashPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;
    // canvas.drawPath(path, dashPaint);
    */
  
    // Actually simpler: Let's just make it a "stone path" look with no dashes, or simple dots.
    // I'll stick to a solid lighter inner path for now to be safe.
    
    final innerRoadPaint = Paint()
      ..color = const Color(0xFFEFEBE9) // Lighter brown center
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20.0
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, innerRoadPaint);
    
    // Draw stepping stones at intervals? 
    // Keeping it simple and clean is better than complex and broken.
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class MapBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Bug Garden Section (Top)
    _drawTrees(canvas, size, 0, size.height * 0.35, const Color(0xFF2E7D32)); // Dark Green
    
    // 2. Magic Forest (Middle)
    _drawClouds(canvas, size, size.height * 0.35, size.height * 0.7);
    
    // 3. Star Galaxy (Bottom)
    _drawStars(canvas, size, size.height * 0.7, size.height);
  }

  void _drawTrees(Canvas canvas, Size size, double startY, double endY, Color color) {
    final paint = Paint()..color = color.withOpacity(0.4);
    
    // Simple tree triangles scattered
    // Since we don't want random flickering on repaint, we should use deterministic positions or pre-calc.
    // But CustomPainter repaints often. 
    // For a hackathon/demo, we'll just fix some positions based on width/height.
    
    final treePositions = [
      Offset(size.width * 0.1, startY + 50),
      Offset(size.width * 0.8, startY + 100),
      Offset(size.width * 0.2, startY + 200),
      Offset(size.width * 0.85, startY + 300),
      Offset(size.width * 0.15, startY + 450),
    ];

    for (var pos in treePositions) {
     if (pos.dy < endY) {
        final path = Path();
        path.moveTo(pos.dx, pos.dy - 40);
        path.lineTo(pos.dx - 25, pos.dy);
        path.lineTo(pos.dx + 25, pos.dy);
        path.close();
        canvas.drawPath(path, paint);
      }
    }
  }

  void _drawClouds(Canvas canvas, Size size, double startY, double endY) {
    final paint = Paint()..color = Colors.white.withOpacity(0.3);
    
    final cloudPositions = [
      Offset(size.width * 0.8, startY + 50),
      Offset(size.width * 0.2, startY + 150),
      Offset(size.width * 0.7, startY + 280),
    ];

    for (var pos in cloudPositions) {
       if (pos.dy < endY) {
        canvas.drawCircle(pos, 30, paint);
        canvas.drawCircle(Offset(pos.dx + 25, pos.dy + 5), 35, paint);
        canvas.drawCircle(Offset(pos.dx - 20, pos.dy + 10), 25, paint);
      }
    }
  }

  void _drawStars(Canvas canvas, Size size, double startY, double endY) {
    final paint = Paint()..color = Colors.white.withOpacity(0.6);
    
    // Draw some stars
    final starPositions = [
       Offset(size.width * 0.1, startY + 40),
       Offset(size.width * 0.5, startY + 80),
       Offset(size.width * 0.9, startY + 150),
       Offset(size.width * 0.3, startY + 220),
       Offset(size.width * 0.7, startY + 300),
    ];

    for (var pos in starPositions) {
      if (pos.dy < endY) {
        canvas.drawCircle(pos, 3, paint);
      }
    }
    
    // A planet
    final planetPaint = Paint()..color = Colors.purpleAccent.withOpacity(0.3);
    canvas.drawCircle(Offset(size.width * 0.8, startY + 180), 30, planetPaint);
    final ringPaint = Paint()..color = Colors.white.withOpacity(0.3)..style = PaintingStyle.stroke..strokeWidth = 3;
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.8, startY + 180), width: 80, height: 20), ringPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
