import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/flashcards_service.dart';
import '../../widgets/common/custom_toast.dart';

/// FlashcardsScreen - Interactive flashcard system with spaced repetition
///
/// Features:
/// - Swipe-to-flip gesture animations
/// - Subject-wise card decks
/// - Know/Review marking system
/// - Spaced repetition algorithm
/// - Progress tracking
/// - Create custom cards
/// - 15+ pre-made demo cards
/// - Offline support
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  String _selectedSubject = 'All';
  String _selectedDifficulty = 'All';
  late List<Flashcard> _allCards;
  late List<Flashcard> _filteredCards;
  late List<Flashcard> _currentDeck;

  // Card states
  bool _showAnswer = false;
  int _currentCardIndex = 0;
  int _cardsStudied = 0;
  int _cardsKnown = 0;

  // Statistics
  int _totalCardsStudied = 0;
  int _totalCardsMastered = 0;
  int _currentStreak = 0;

  final List<String> _subjects = ['All', ...FlashcardsService.getSubjects()];
  final List<String> _difficulties = FlashcardsService.getDifficulties();

  @override
  void initState() {
    super.initState();
    _initializeCards();
    _filterCards();
  }

  void _initializeCards() {
    setState(() {
      _allCards = FlashcardsService.getFlashcards();
      _filteredCards = List.from(_allCards);
      _currentDeck = List.from(_filteredCards);
    });
  }

  void _filterCards() {
    setState(() {
      _filteredCards = FlashcardsService.getFlashcards(
        subject: _selectedSubject == 'All' ? null : _selectedSubject,
        difficulty: _selectedDifficulty == 'All' ? null : _selectedDifficulty,
      );
      _currentDeck = List.from(_filteredCards);
      _currentCardIndex = 0;
      _showAnswer = false;
    });
  }

  void _flipCard() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  void _markAsKnown() {
    if (_currentDeck.isEmpty) return;

    final currentCard = _currentDeck[_currentCardIndex];
    final updatedCard = FlashcardsService.updateCardReview(currentCard, true);

    setState(() {
      // Update the card in all lists
      final indexInAll = _allCards.indexWhere((card) => card.id == currentCard.id);
      if (indexInAll != -1) {
        _allCards[indexInAll] = updatedCard;
      }

      _cardsKnown++;
      _cardsStudied++;
      _totalCardsMastered++;
      _showAnswer = false;
    });

    _nextCard();
  }

  void _markForReview() {
    if (_currentDeck.isEmpty) return;

    final currentCard = _currentDeck[_currentCardIndex];
    final updatedCard = FlashcardsService.updateCardReview(currentCard, false);

    setState(() {
      // Update the card in all lists
      final indexInAll = _allCards.indexWhere((card) => card.id == currentCard.id);
      if (indexInAll != -1) {
        _allCards[indexInAll] = updatedCard;
      }

      _cardsStudied++;
      _showAnswer = false;
    });

    _nextCard();
  }

  void _nextCard() {
    if (_currentCardIndex < _currentDeck.length - 1) {
      setState(() {
        _currentCardIndex++;
        _showAnswer = false;
      });
    } else {
      // End of deck
      _showCompletionDialog();
    }
  }

  void _previousCard() {
    if (_currentCardIndex > 0) {
      setState(() {
        _currentCardIndex--;
        _showAnswer = false;
      });
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('🎉 Study Session Complete!'),
        content: Text(
          'You studied ${_cardsStudied} cards today!\n'
          'Cards known: ${_cardsKnown}\n'
          'Keep up the great work!',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetSession();
            },
            child: Text('Study Again'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  void _resetSession() {
    setState(() {
      _currentCardIndex = 0;
      _cardsStudied = 0;
      _cardsKnown = 0;
      _showAnswer = false;
    });
  }

  void _showCreateCardDialog() {
    final frontController = TextEditingController();
    final backController = TextEditingController();
    String selectedSubject = 'Mathematics';
    String selectedDifficulty = 'Medium';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Create New Card'),
        content: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedSubject,
                decoration: InputDecoration(labelText: 'Subject'),
                items: _subjects.where((s) => s != 'All').map((subject) {
                  return DropdownMenuItem(value: subject, child: Text(subject));
                }).toList(),
                onChanged: (value) => selectedSubject = value!,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedDifficulty,
                decoration: InputDecoration(labelText: 'Difficulty'),
                items: _difficulties.where((d) => d != 'All').map((difficulty) {
                  return DropdownMenuItem(value: difficulty, child: Text(difficulty));
                }).toList(),
                onChanged: (value) => selectedDifficulty = value!,
              ),
              SizedBox(height: 16),
              TextField(
                controller: frontController,
                decoration: InputDecoration(
                  labelText: 'Front (Question)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 16),
              TextField(
                controller: backController,
                decoration: InputDecoration(
                  labelText: 'Back (Answer)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (frontController.text.isNotEmpty && backController.text.isNotEmpty) {
                _addCustomCard(
                  frontController.text,
                  backController.text,
                  selectedSubject,
                  selectedDifficulty,
                );
                Navigator.of(context).pop();
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }

  void _addCustomCard(String front, String back, String subject, String difficulty) {
    final newCard = Flashcard(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      subject: subject,
      difficulty: difficulty,
      front: front,
      back: back,
      tags: ['custom'],
      nextReview: DateTime.now(),
    );

    setState(() {
      _allCards.add(newCard);
      _filterCards();
    });

    CustomToast.show(context, '✅ New flashcard created!', ToastType.success);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flashcards'),
        backgroundColor: Color(0xFF8B5CF6),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _showCreateCardDialog,
          ),
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF8B5CF6),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Stats Header
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    _buildStatCard('Today', '$_cardsStudied', Icons.school),
                    SizedBox(width: 12),
                    _buildStatCard('Known', '$_cardsKnown', Icons.check_circle),
                    SizedBox(width: 12),
                    _buildStatCard('Deck', '${_currentDeck.length}', Icons.style),
                  ],
                ),
              ),

              // Filters
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildFilterChip('Subject: $_selectedSubject'),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _buildFilterChip('Level: $_selectedDifficulty'),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Progress indicator
              if (_currentDeck.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: LinearProgressIndicator(
                    value: (_currentCardIndex + 1) / _currentDeck.length,
                    backgroundColor: Colors.white.withOpacity(0.3),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),

              SizedBox(height: 16),

              // Main flashcard area
              Expanded(
                child: _currentDeck.isEmpty
                    ? _buildEmptyState()
                    : _buildFlashcardArea(),
              ),

              // Action buttons
              if (_currentDeck.isNotEmpty)
                Container(
                  padding: EdgeInsets.all(16),
                  color: Color(0xFFF8F9FE),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _markForReview,
                          icon: Icon(Icons.close),
                          label: Text('Need Review'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFF59E0B),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _markAsKnown,
                          icon: Icon(Icons.check),
                          label: Text('Got it!'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF10B981),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xFF8B5CF6).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: Color(0xFF8B5CF6), size: 20),
            SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return GestureDetector(
      onTap: () {
        if (label.startsWith('Subject:')) {
          _showSubjectFilter();
        } else if (label.startsWith('Level:')) {
          _showDifficultyFilter();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Color(0xFF8B5CF6).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.arrow_drop_down, size: 16, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: AppColors.gray400),
          SizedBox(height: 16),
          Text(
            'No flashcards found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your filters or create a new card',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _showCreateCardDialog,
            icon: Icon(Icons.add),
            label: Text('Create Card'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF8B5CF6),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlashcardArea() {
    final currentCard = _currentDeck[_currentCardIndex];

    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Card counter
          Text(
            '${_currentCardIndex + 1} of ${_currentDeck.length}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 16),

          // Flashcard
          Expanded(
            child: GestureDetector(
              onTap: _flipCard,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: _showAnswer
                      ? _buildCardBack(currentCard)
                      : _buildCardFront(currentCard),
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          // Navigation buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _currentCardIndex > 0 ? _previousCard : null,
                icon: Icon(Icons.arrow_back),
                color: Colors.white,
                disabledColor: Colors.white.withOpacity(0.3),
              ),

              Text(
                _showAnswer ? 'Tap to see question' : 'Tap to see answer',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),

              IconButton(
                onPressed: _currentCardIndex < _currentDeck.length - 1 ? _nextCard : null,
                icon: Icon(Icons.arrow_forward),
                color: Colors.white,
                disabledColor: Colors.white.withOpacity(0.3),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardFront(Flashcard card) {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Subject and difficulty badges
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF8B5CF6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  card.subject,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8B5CF6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(card.difficulty).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  card.difficulty,
                  style: TextStyle(
                    fontSize: 12,
                    color: _getDifficultyColor(card.difficulty),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Question text
          Expanded(
            child: Center(
              child: Text(
                card.front,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          SizedBox(height: 16),

          // Tags
          if (card.tags.isNotEmpty)
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: card.tags.map<Widget>((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.gray100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildCardBack(Flashcard card) {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Subject and difficulty badges (same as front)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF8B5CF6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  card.subject,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8B5CF6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(card.difficulty).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  card.difficulty,
                  style: TextStyle(
                    fontSize: 12,
                    color: _getDifficultyColor(card.difficulty),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Answer text
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                card.back,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
                textAlign: TextAlign.left,
              ),
            ),
          ),

          SizedBox(height: 16),

          // Tags (same as front)
          if (card.tags.isNotEmpty)
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: card.tags.map<Widget>((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.gray100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Color(0xFF10B981);
      case 'Medium':
        return Color(0xFFF59E0B);
      case 'Hard':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  void _showSubjectFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Subject',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            ..._subjects.map((subject) => ListTile(
              title: Text(subject),
              leading: Radio<String>(
                value: subject,
                groupValue: _selectedSubject,
                onChanged: (value) {
                  setState(() => _selectedSubject = value!);
                  Navigator.of(context).pop();
                  _filterCards();
                },
                activeColor: Color(0xFF8B5CF6),
              ),
              onTap: () {
                setState(() => _selectedSubject = subject);
                Navigator.of(context).pop();
                _filterCards();
              },
            )),
          ],
        ),
      ),
    );
  }

  void _showDifficultyFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Difficulty',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            ..._difficulties.map((difficulty) => ListTile(
              title: Text(difficulty),
              leading: Radio<String>(
                value: difficulty,
                groupValue: _selectedDifficulty,
                onChanged: (value) {
                  setState(() => _selectedDifficulty = value!);
                  Navigator.of(context).pop();
                  _filterCards();
                },
                activeColor: Color(0xFF8B5CF6),
              ),
              onTap: () {
                setState(() => _selectedDifficulty = difficulty);
                Navigator.of(context).pop();
                _filterCards();
              },
            )),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Filter Options'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Subject: $_selectedSubject'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.of(context).pop();
                _showSubjectFilter();
              },
            ),
            ListTile(
              title: Text('Difficulty: $_selectedDifficulty'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.of(context).pop();
                _showDifficultyFilter();
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}
