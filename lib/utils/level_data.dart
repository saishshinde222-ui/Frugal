import 'measurement_data.dart';

class Level {
  final int id;
  final String worldTitleEn;
  final String worldTitleEs;
  final String titleEn;
  final String titleEs;
  final String instructionEn;
  final String instructionEs;
  final String learnContentEn; // Educational content for Learn section
  final String learnContentEs; // Educational content for Learn section (Spanish)
  final String gameMode; // 'matching', 'catching', 'quiz', 'lab'
  final List<String> allowedUnitSymbols;
  final String icon;
  final int difficulty; // 1-5

  Level({
    required this.id,
    required this.worldTitleEn,
    required this.worldTitleEs,
    required this.titleEn,
    required this.titleEs,
    required this.instructionEn,
    required this.instructionEs,
    required this.learnContentEn,
    required this.learnContentEs,
    required this.gameMode,
    required this.allowedUnitSymbols,
    required this.icon,
    this.difficulty = 1,
  });
}

class LevelData {
  static final List<Level> levels = [
    // --- World 1: Bug Garden (Small) ---
    Level(
      id: 1,
      worldTitleEn: 'Bug Garden',
      worldTitleEs: 'Jardín de Bichos',
      titleEn: 'Meet the Centimeter',
      titleEs: 'Conoce el Centímetro',
      instructionEn: 'A centimeter is tiny! Use it to measure bugs.',
      instructionEs: '¡Un centímetro es diminuto! Úsalo para medir bichos.',
      learnContentEn: 'I am very small. I am the size of a Ladybug! 🐞\n\nThis Worm is 5 cm long. That means he is 5 Ladybugs long!\n\nCan you measure him?',
      learnContentEs: 'Soy muy pequeño. ¡Soy del tamaño de una mariquita! 🐞\n\nEste gusano mide 5 cm. ¡Eso significa que mide 5 mariquitas!\n\n¿Puedes medirlo?',
      gameMode: 'matching',
      allowedUnitSymbols: ['cm'],
      icon: '🐜',
      difficulty: 1,
    ),
    Level(
      id: 2,
      worldTitleEn: 'Pizza Kitchen',
      worldTitleEs: 'Cocina de Pizza',
      titleEn: 'Chef\'s Slicing',
      titleEs: 'Rebanadas del Chef',
      instructionEn: 'Slice the dough to the correct length in inches!',
      instructionEs: '¡Corta la masa a la longitud correcta en pulgadas!',
      learnContentEn: '👨‍🍳 Mamma Mia! I am Chef Luigi! 🍕\n\nIn my kitchen, we measure pizza and dough in INCHES (in).\n\nAn inch is bigger than a centimeter. It is about the width of a big pepperoni slice! 🧀\n\nHelp me slice the ingredients for the perfect pizza!',
      learnContentEs: '👨‍🍳 ¡Mamma Mia! ¡Soy el Chef Luigi! 🍕\n\nEn mi cocina, medimos la pizza y la masa en PULGADAS (in).\n\nUna pulgada es más grande que un centímetro. ¡Es del ancho de una rebanada grande de pepperoni! 🧀\n\n¡Ayúdame a cortar los ingredientes para la pizza perfecta!',
      gameMode: 'slicing',
      allowedUnitSymbols: ['in'],
      icon: '🍕', 
      difficulty: 1,
    ),
    Level(
      id: 3,
      worldTitleEn: 'Bug Garden',
      worldTitleEs: 'Jardín de Bichos',
      titleEn: 'Bug Hunt Match',
      titleEs: 'Caza de Bichos',
      instructionEn: 'Find things measured in cm and inches!',
      instructionEs: '¡Encuentra cosas medidas en cm y pulgadas!',
      learnContentEn: '🐞 Great job learning about centimeters AND inches! You\'re becoming a measurement master! 🌟\n\nNow you know TWO ways to measure small things:\n• Centimeters (cm) - used all over the world\n• Inches (in) - popular in the USA\n\nLet\'s practice matching objects to their measurements!',
      learnContentEs: '🐞 ¡Buen trabajo aprendiendo sobre centímetros Y pulgadas! ¡Te estás convirtiendo en un maestro de medidas! 🌟\n\nAhora conoces DOS formas de medir cosas pequeñas:\n• Centímetros (cm) - usados en todo el mundo\n• Pulgadas (in) - populares en EE.UU.\n\n¡Practiquemos emparejando objetos con sus medidas!',
      gameMode: 'matching',
      allowedUnitSymbols: ['cm', 'in'],
      icon: '🐞',
      difficulty: 1,
    ),
    Level(
      id: 4,
      worldTitleEn: 'Bug Garden',
      worldTitleEs: 'Jardín de Bichos',
      titleEn: 'Tiny Ruler Lab',
      titleEs: 'Laboratorio de Regla',
      instructionEn: 'Practice measuring everything!',
      instructionEs: '¡Practica midiéndolo todo!',
      learnContentEn: '📏 Welcome to the Measurement Lab! You\'re a real scientist now! 👩‍🔬\n\nIn this lab, YOU get to practice converting between centimeters and inches. Use your measuring skills to solve puzzles!\n\nRemember: Both units measure the same things, just in different ways. Let\'s experiment!',
      learnContentEs: '📏 ¡Bienvenido al Laboratorio de Medidas! ¡Ahora eres un científico de verdad! 👩‍🔬\n\nEn este laboratorio, TÚ practicas convirtiendo entre centímetros y pulgadas. ¡Usa tus habilidades para resolver acertijos!\n\nRecuerda: Ambas unidades miden lo mismo, solo de formas diferentes. ¡Experimentemos!',
      gameMode: 'lab', 
      allowedUnitSymbols: ['cm', 'in'],
      icon: '📏',
      difficulty: 1,
    ),

    // --- World 2: Magic Forest (Medium) ---
    Level(
      id: 5,
      worldTitleEn: 'Magic Forest',
      worldTitleEs: 'Bosque Mágico',
      titleEn: 'Meet the Meter',
      titleEs: 'Conoce el Metro',
      instructionEn: 'A meter is for big things, like bushes!',
      instructionEs: '¡Un metro es para cosas grandes, como arbustos!',
      learnContentEn: '🌲 Hello! I\'m Meter the Tree! I\'m much BIGGER than centimeters!\n\nI\'m used to measure bigger things like trees, rooms, and even playgrounds! 1 meter = 100 centimeters. That\'s a lot!\n\nWhen you see "m" that\'s me - helping measure medium-sized things. Ready to see how big I am?',
      learnContentEs: '🌲 ¡Hola! ¡Soy Metro el Árbol! ¡Soy mucho MÁS GRANDE que los centímetros!\n\n¡Me usan para medir cosas más grandes como árboles, cuartos y hasta parques! 1 metro = 100 centímetros. ¡Eso es mucho!\n\nCuando veas "m" ¡ese soy yo! ¿Listo para ver qué tan grande soy?',
      gameMode: 'matching',
      allowedUnitSymbols: ['m'],
      icon: '🌲', 
      difficulty: 2,
    ),
    Level(
      id: 6,
      worldTitleEn: 'Magic Forest',
      worldTitleEs: 'Bosque Mágico',
      titleEn: 'Meet the Foot',
      titleEs: 'Conoce el Pie',
      instructionEn: 'A foot is... like a foot! 🦶',
      instructionEs: '¡Un pe is... como un pie! 🦶',
      learnContentEn: '👞 Hey there! I\'m Foot the Shoe! Guess what? I\'m literally the size of a grown-up\'s foot! 🦶\n\nPeople in the USA use feet to measure medium things. 1 foot is about 30 centimeters, a bit smaller than a meter.\n\nWhen you see "ft" that\'s feet! Let\'s measure some forest stuff together!',
      learnContentEs: '👞 ¡Hola! ¡Soy Pie el Zapato! ¿Adivina qué? ¡Literalmente tengo el tamaño del pie de un adulto! 🦶\n\nLa gente en EE.UU. usa pies para medir cosas medianas. 1 pie son unos 30 centímetros, un poco más pequeño que un metro.\n\nCuando veas "ft" ¡esos son pies! ¡Midamos cosas del bosque juntos!',
      gameMode: 'matching',
      allowedUnitSymbols: ['ft'],
      icon: '👞',
      difficulty: 2,
    ),
    Level(
      id: 7,
      worldTitleEn: 'Magic Forest',
      worldTitleEs: 'Bosque Mágico',
      titleEn: 'Forest Ranger',
      titleEs: 'Guardabosques',
      instructionEn: 'Match the trees and animals!',
      instructionEs: '¡Empareja los árboles y animales!',
      learnContentEn: '🦊 Welcome Forest Ranger! You\'ve learned about meters AND feet! 🎉\n\nNow you can measure medium-sized things in TWO ways! Plus, here\'s a bonus: YARDS (yd) - another unit similar to meters!\n\nYou\'re ready to explore the whole forest and measure everything! Let\'s match!',
      learnContentEs: '🦊 ¡Bienvenido Guardabosques! ¡Has aprendido sobre metros Y pies! 🎉\n\n¡Ahora puedes medir cosas medianas de DOS maneras! Además, aquí hay un bono: YARDAS (yd) - ¡otra unidad similar a metros!\n\n¡Estás listo para explorar todo el bosque y medir todo! ¡Emparejemos!',
      gameMode: 'matching',
      allowedUnitSymbols: ['m', 'ft', 'yd'],
      icon: '🦊',
      difficulty: 2,
    ),
    Level(
      id: 8,
      worldTitleEn: 'Magic Forest',
      worldTitleEs: 'Bosque Mágico',
      titleEn: 'Tree Measuring Lab',
      titleEs: 'Laboratorio de Árboles',
      instructionEn: 'Practice measuring the forest!',
      instructionEs: '¡Practica midiendo el bosque!',
      learnContentEn: '🧪 Forest Lab is OPEN! Time to experiment with meters, feet, and yards! 🌳\n\nConverting between these units is like magic - you can describe the same tree in different ways!\n\nLet\'s practice your conversion spells and become a forest measurement wizard!',
      learnContentEs: '🧪 ¡El Laboratorio del Bosque está ABIERTO! ¡Hora de experimentar con metros, pies y yardas! 🌳\n\n¡Convertir entre estas unidades es como magia - puedes describir el mismo árbol de diferentes formas!\n\n¡Practiquemos tus hechizos de conversión y conviértete en un mago de medidas forestales!',
      gameMode: 'lab',
      allowedUnitSymbols: ['m', 'ft', 'yd'],
      icon: '🧪',
      difficulty: 2,
    ),

    // --- World 3: Star Galaxy (Huge) ---
    Level(
      id: 9,
      worldTitleEn: 'Star Galaxy',
      worldTitleEs: 'Galaxia de Estrellas',
      titleEn: 'Space Distances',
      titleEs: 'Distancias Espaciales',
      instructionEn: 'Kilometers (and Miles) are for space!',
      instructionEs: '¡Kilómetros (y Millas) son para el espacio!',
      learnContentEn: '🚀 Greetings Earthling! I\'m Kilometer the Rocket! I measure HUGE distances! 🌍\n\nI\'m perfect for measuring cities, countries, and even space! 1 kilometer = 1000 meters. That\'s really far!\n\nMiles (mi) work the same way - they\'re just used in different countries. Ready to explore the galaxy?',
      learnContentEs: '🚀 ¡Saludos terrícola! ¡Soy Kilómetro el Cohete! ¡Mido distancias ENORMES! 🌍\n\n¡Soy perfecto para medir ciudades, países y hasta el espacio! 1 kilómetro = 1000 metros. ¡Eso es muy lejos!\n\nLas millas (mi) funcionan igual - solo se usan en diferentes países. ¿Listo para explorar la galaxia?',
      gameMode: 'matching',
      allowedUnitSymbols: ['km', 'mi'],
      icon: '🚀',
      difficulty: 3,
    ),
    Level(
      id: 10,
      worldTitleEn: 'Star Galaxy',
      worldTitleEs: 'Galaxia de Estrellas',
      titleEn: 'Galaxy Quest',
      titleEs: 'Misión Galáctica',
      instructionEn: 'Match the planets and stars!',
      instructionEs: '¡Empareja los planetas y estrellas!',
      learnContentEn: '🪐 Space Explorer! You\'re traveling through the cosmos now! ✨\n\nKilometers and miles help us measure the distance between planets, stars, and galaxies! These are the BIGGEST measurement units you\'ve learned!\n\nLet\'s go on a galaxy quest and match cosmic distances!',
      learnContentEs: '🪐 ¡Explorador Espacial! ¡Ahora viajas por el cosmos! ✨\n\n¡Los kilómetros y millas nos ayudan a medir la distancia entre planetas, estrellas y galaxias! ¡Estas son las unidades MÁS GRANDES que has aprendido!\n\n¡Vamos a una misión galáctica y emparejemos distancias cósmicas!',
      gameMode: 'matching',
      allowedUnitSymbols: ['km', 'mi'],
      icon: '🪐',
      difficulty: 3,
    ),
    Level(
      id: 11,
      worldTitleEn: 'Star Galaxy',
      worldTitleEs: 'Galaxia de Estrellas',
      titleEn: 'Universal Master',
      titleEs: 'Maestro Universal',
      instructionEn: 'You are a Master Measurer!',
      instructionEs: '¡Eres un Maestro Medidor!',
      learnContentEn: '🎓 CONGRATULATIONS! You\'ve learned ALL the measurement units! 🌟\n\nFrom tiny centimeters to massive kilometers, you can measure ANYTHING in the universe!\n\nNow it\'s time for the ultimate challenge - use ALL your measurement knowledge to become a Universal Master!',
      learnContentEs: '🎓 ¡FELICITACIONES! ¡Has aprendido TODAS las unidades de medida! 🌟\n\n¡Desde pequeños centímetros hasta enormes kilómetros, puedes medir CUALQUIER COSA en el universo!\n\nAhora es hora del desafío final - ¡usa TODO tu conocimiento de medidas para convertirte en un Maestro Universal!',
      gameMode: 'lab',
      allowedUnitSymbols: ['km', 'mi', 'm', 'cm', 'in', 'ft'],
      icon: '🎓',
      difficulty: 3,
    ),
  ];

  static Level getLevel(int id) {
    return levels.firstWhere((level) => level.id == id, orElse: () => levels.first);
  }
}
