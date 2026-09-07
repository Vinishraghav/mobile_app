import 'package:flutter/material.dart';

/// Flashcard Model for practice flashcards
class Flashcard {
  final String id;
  final String subject;
  final String difficulty;
  final String front;
  final String back;
  final List<String> tags;
  final DateTime nextReview;
  final int reviewCount;
  final double easeFactor;
  final int interval;
  final bool isKnown;

  Flashcard({
    required this.id,
    required this.subject,
    required this.difficulty,
    required this.front,
    required this.back,
    this.tags = const [],
    required this.nextReview,
    this.reviewCount = 0,
    this.easeFactor = 2.5,
    this.interval = 1,
    this.isKnown = false,
  });

  Flashcard copyWith({
    String? id,
    String? subject,
    String? difficulty,
    String? front,
    String? back,
    List<String>? tags,
    DateTime? nextReview,
    int? reviewCount,
    double? easeFactor,
    int? interval,
    bool? isKnown,
  }) {
    return Flashcard(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      difficulty: difficulty ?? this.difficulty,
      front: front ?? this.front,
      back: back ?? this.back,
      tags: tags ?? this.tags,
      nextReview: nextReview ?? this.nextReview,
      reviewCount: reviewCount ?? this.reviewCount,
      easeFactor: easeFactor ?? this.easeFactor,
      interval: interval ?? this.interval,
      isKnown: isKnown ?? this.isKnown,
    );
  }
}

/// FlashcardsService - Service for managing practice flashcards
///
/// Features:
/// - Demo flashcards for all subjects
/// - Spaced repetition algorithm
/// - Filter by subject and difficulty
/// - Add custom flashcards
class FlashcardsService {
  static List<Flashcard> _demoFlashcards = [
    // Mathematics (3 cards)
    Flashcard(
      id: 'math_1',
      subject: 'Mathematics',
      difficulty: 'Easy',
      front: 'What is the derivative of x²?',
      back: 'The derivative of x² is 2x.\n\nUsing the power rule: d/dx(xⁿ) = nx^(n-1)\nFor x²: n=2, so 2x^(2-1) = 2x',
      tags: ['calculus', 'derivatives'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'math_2',
      subject: 'Mathematics',
      difficulty: 'Medium',
      front: 'Solve for x:\n2x + 5 = 15',
      back: '2x = 15 - 5\n2x = 10\nx = 5\n\nSubtract 5 from both sides, then divide by 2.',
      tags: ['algebra', 'equations'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'math_3',
      subject: 'Mathematics',
      difficulty: 'Easy',
      front: 'What is the area of a circle?',
      back: 'Area = πr²\n\nWhere π ≈ 3.14159 and r is the radius.\n\nFor a circle with radius 5: Area = π(5)² = 25π ≈ 78.54',
      tags: ['geometry', 'circles'],
      nextReview: DateTime(2024, 1, 1),
    ),

    // Physics (3 cards)
    Flashcard(
      id: 'physics_1',
      subject: 'Physics',
      difficulty: 'Medium',
      front: 'What is Newton\'s First Law?',
      back: 'An object at rest stays at rest, and an object in motion stays in motion at constant velocity, unless acted upon by an external force.\n\nThis is also known as the Law of Inertia.',
      tags: ['newton', 'motion', 'inertia'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'physics_2',
      subject: 'Physics',
      difficulty: 'Hard',
      front: 'What is the speed of light?',
      back: 'The speed of light in vacuum is approximately 3.00 × 10⁸ m/s.\n\nIt\'s the fastest speed in the universe and is constant regardless of the observer\'s motion.',
      tags: ['light', 'speed', 'constant'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'physics_3',
      subject: 'Physics',
      difficulty: 'Easy',
      front: 'What is gravity?',
      back: 'Gravity is the force that attracts objects with mass towards each other.\n\nIt\'s described by Newton\'s law of universal gravitation: F = G(m₁m₂)/r²',
      tags: ['gravity', 'force', 'newton'],
      nextReview: DateTime(2024, 1, 1),
    ),

    // Computer Science (3 cards)
    Flashcard(
      id: 'cs_1',
      subject: 'Computer Science',
      difficulty: 'Easy',
      front: 'What is Big O notation?',
      back: 'Big O notation describes the upper bound of an algorithm\'s time or space complexity.\n\nO(1) - Constant time\nO(log n) - Logarithmic\nO(n) - Linear\nO(n²) - Quadratic',
      tags: ['algorithms', 'complexity'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'cs_2',
      subject: 'Computer Science',
      difficulty: 'Medium',
      front: 'What is a stack data structure?',
      back: 'A stack is a LIFO (Last In, First Out) data structure.\n\nOperations:\n• Push: Add to top\n• Pop: Remove from top\n• Peek: View top element\n• isEmpty: Check if empty',
      tags: ['data structures', 'lifo'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'cs_3',
      subject: 'Computer Science',
      difficulty: 'Easy',
      front: 'What is recursion?',
      back: 'Recursion is when a function calls itself to solve a problem.\n\nBase case: Stops the recursion\nRecursive case: Calls itself with modified parameters\n\nExample: Factorial function',
      tags: ['programming', 'functions', 'recursion'],
      nextReview: DateTime(2024, 1, 1),
    ),

    // Biology (3 cards)
    Flashcard(
      id: 'bio_1',
      subject: 'Biology',
      difficulty: 'Easy',
      front: 'What is photosynthesis?',
      back: 'Photosynthesis is the process by which plants convert light energy into chemical energy.\n\n6CO₂ + 6H₂O + light → C₆H₁₂O₆ + 6O₂\n\nRequires chlorophyll and occurs in chloroplasts.',
      tags: ['plants', 'energy', 'chlorophyll'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'bio_2',
      subject: 'Biology',
      difficulty: 'Medium',
      front: 'What is DNA?',
      back: 'DNA (Deoxyribonucleic Acid) is the genetic material that carries hereditary information.\n\nStructure: Double helix\nBases: A, T, G, C\nFunction: Stores and transmits genetic information',
      tags: ['genetics', 'dna', 'heredity'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'bio_3',
      subject: 'Biology',
      difficulty: 'Easy',
      front: 'What is a cell?',
      back: 'A cell is the basic unit of life.\n\nProkaryotic: No nucleus (bacteria)\nEukaryotic: Has nucleus (plants, animals)\nOrganelles: Mitochondria, ribosomes, etc.',
      tags: ['cell biology', 'structure'],
      nextReview: DateTime(2024, 1, 1),
    ),

    // Chemistry (3 cards)
    Flashcard(
      id: 'chem_1',
      subject: 'Chemistry',
      difficulty: 'Medium',
      front: 'What is an ionic bond?',
      back: 'An ionic bond is formed when one atom transfers electrons to another atom.\n\nExample: Na + Cl → Na⁺ + Cl⁻ → NaCl\n\nResults in charged ions attracted by electrostatic forces.',
      tags: ['bonds', 'ions', 'electrons'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'chem_2',
      subject: 'Chemistry',
      difficulty: 'Easy',
      front: 'What is H₂O?',
      back: 'H₂O is the chemical formula for water.\n\nComposition: 2 hydrogen atoms + 1 oxygen atom\nStructure: Bent molecular geometry\nProperties: Universal solvent, high boiling point',
      tags: ['compounds', 'water', 'molecules'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'chem_3',
      subject: 'Chemistry',
      difficulty: 'Easy',
      front: 'What is the periodic table?',
      back: 'The periodic table organizes elements by atomic number and properties.\n\nRows: Periods (energy levels)\nColumns: Groups (similar properties)\nElements: 118 confirmed elements',
      tags: ['elements', 'periodic table', 'organization'],
      nextReview: DateTime(2024, 1, 1),
    ),

    // English (3 cards)
    Flashcard(
      id: 'eng_1',
      subject: 'English Literature',
      difficulty: 'Easy',
      front: 'What is a metaphor?',
      back: 'A metaphor is a figure of speech that directly compares two unlike things without using "like" or "as".\n\nExample: "Time is a thief" - compares time to a thief stealing moments.',
      tags: ['literary devices', 'comparison'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'eng_2',
      subject: 'English Literature',
      difficulty: 'Medium',
      front: 'What is iambic pentameter?',
      back: 'Iambic pentameter is a rhythmic pattern in poetry.\n\nStructure: 10 syllables per line\nPattern: Unstressed-stressed (iamb) × 5\nExample: "Shall I com-PARE thee TO a SUM-mer\'s DAY?"',
      tags: ['poetry', 'rhythm', 'meter'],
      nextReview: DateTime(2024, 1, 1),
    ),
    Flashcard(
      id: 'eng_3',
      subject: 'English Literature',
      difficulty: 'Easy',
      front: 'What is a protagonist?',
      back: 'The protagonist is the main character in a story.\n\nRole: Drives the plot forward\nTypes: Hero, anti-hero, everyman\nContrast: Antagonist (opposes protagonist)',
      tags: ['characters', 'story elements'],
      nextReview: DateTime(2024, 1, 1),
    ),
  ];

  static List<Flashcard> getFlashcards({String? subject, String? difficulty}) {
    var cards = subject == null
        ? _demoFlashcards
        : _demoFlashcards.where((card) => card.subject == subject).toList();

    if (difficulty != null && difficulty != 'All') {
      cards = cards.where((card) => card.difficulty == difficulty).toList();
    }

    return cards;
  }

  static List<String> getSubjects() {
    return _demoFlashcards.map((card) => card.subject).toSet().toList();
  }

  static List<String> getDifficulties() {
    return ['All', 'Easy', 'Medium', 'Hard'];
  }

  static Flashcard updateCardReview(Flashcard card, bool wasCorrect) {
    var newReviewCount = card.reviewCount + 1;
    var newEaseFactor = card.easeFactor;
    var newInterval = card.interval;

    // Spaced repetition algorithm (simplified SM-2)
    if (wasCorrect) {
      newEaseFactor = (card.easeFactor + 0.1).clamp(1.3, 2.5);
      newInterval = (card.interval * card.easeFactor).round();
    } else {
      newEaseFactor = (card.easeFactor - 0.2).clamp(1.3, 2.5);
      newInterval = 1;
    }

    var newNextReview = DateTime.now().add(Duration(days: newInterval));

    return card.copyWith(
      reviewCount: newReviewCount,
      easeFactor: newEaseFactor,
      interval: newInterval,
      nextReview: newNextReview,
    );
  }
}
