import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// QuizBattleScreen - Real-time 1v1 quiz battles
///
/// Features:
/// - Matchmaking system
/// - Live quiz interface with 30-second timers
/// - Real-time scoring
/// - Opponent avatars and progress
/// - Victory/Defeat animations
/// - Points system and leaderboards
/// - Battle history
/// - Challenge friends functionality
/// - Demo mode with AI opponent
class QuizBattleScreen extends StatefulWidget {
  const QuizBattleScreen({super.key});

  @override
  State<QuizBattleScreen> createState() => _QuizBattleScreenState();
}

class _QuizBattleScreenState extends State<QuizBattleScreen> {
  // Battle states
  String _battleState = 'menu'; // menu, matchmaking, battle, results
  bool _isSearching = false;
  int _searchTime = 0;
  late Timer _searchTimer;

  // Battle data
  Map<String, dynamic>? _opponent;
  List<Map<String, dynamic>> _questions = [];
  int _currentQuestionIndex = 0;
  int _playerScore = 0;
  int _opponentScore = 0;
  String? _selectedAnswer;
  bool _showResult = false;
  bool _battleComplete = false;

  // Timer for questions
  int _questionTimeLeft = 30;
  late Timer _questionTimer;
  bool _questionAnswered = false;

  // Battle statistics
  int _totalBattles = 0;
  int _wins = 0;
  int _currentStreak = 0;
  int _bestStreak = 0;
  int _totalPoints = 0;

  @override
  void initState() {
    super.initState();
    _initializeQuestions();
    _loadStats();
  }

  @override
  void dispose() {
    if (_isSearching) {
      _searchTimer.cancel();
    }
    if (_questionTimer.isActive) {
      _questionTimer.cancel();
    }
    super.dispose();
  }

  void _initializeQuestions() {
    _questions = [
      {
        'id': '1',
        'question': 'What is the capital of France?',
        'options': ['London', 'Berlin', 'Paris', 'Madrid'],
        'correctAnswer': 2,
        'points': 10,
        'timeBonus': 5,
      },
      {
        'id': '2',
        'question': 'What is 2 + 2 × 3?',
        'options': ['12', '10', '8', '6'],
        'correctAnswer': 1,
        'points': 15,
        'timeBonus': 8,
      },
      {
        'id': '3',
        'question': 'Which planet is known as the Red Planet?',
        'options': ['Venus', 'Mars', 'Jupiter', 'Saturn'],
        'correctAnswer': 1,
        'points': 20,
        'timeBonus': 10,
      },
      {
        'id': '4',
        'question': 'What is the largest ocean on Earth?',
        'options': ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
        'correctAnswer': 3,
        'points': 25,
        'timeBonus': 12,
      },
      {
        'id': '5',
        'question': 'Who wrote "Romeo and Juliet"?',
        'options': ['Shakespeare', 'Dickens', 'Austen', 'Bronte'],
        'correctAnswer': 0,
        'points': 30,
        'timeBonus': 15,
      },
      {
        'id': '6',
        'question': 'What is the chemical symbol for gold?',
        'options': ['Go', 'Gd', 'Au', 'Ag'],
        'correctAnswer': 2,
        'points': 35,
        'timeBonus': 18,
      },
      {
        'id': '7',
        'question': 'What is the speed of light?',
        'options': ['3 × 10⁶ m/s', '3 × 10⁸ m/s', '3 × 10¹⁰ m/s', '3 × 10¹² m/s'],
        'correctAnswer': 1,
        'points': 40,
        'timeBonus': 20,
      },
      {
        'id': '8',
        'question': 'Which programming language is Flutter based on?',
        'options': ['Java', 'JavaScript', 'Dart', 'Python'],
        'correctAnswer': 2,
        'points': 45,
        'timeBonus': 22,
      },
      {
        'id': '9',
        'question': 'What is the largest mammal?',
        'options': ['Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus'],
        'correctAnswer': 1,
        'points': 50,
        'timeBonus': 25,
      },
      {
        'id': '10',
        'question': 'What year did World War II end?',
        'options': ['1944', '1945', '1946', '1947'],
        'correctAnswer': 1,
        'points': 55,
        'timeBonus': 28,
      },
    ];
  }

  void _loadStats() {
    // Load demo stats
    setState(() {
      _totalBattles = 47;
      _wins = 32;
      _currentStreak = 5;
      _bestStreak = 12;
      _totalPoints = 12450;
    });
  }

  void _startMatchmaking() {
    setState(() {
      _battleState = 'matchmaking';
      _isSearching = true;
      _searchTime = 0;
    });

    _searchTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _searchTime++;
      });

      // Find opponent after 3-8 seconds
      if (_searchTime >= 3 && _searchTime <= 8) {
        if (DateTime.now().millisecondsSinceEpoch % 4 == 0) {
          _findOpponent();
        }
      }
    });
  }

  void _findOpponent() {
    _searchTimer.cancel();
    setState(() {
      _isSearching = false;
    });

    // Generate random opponent
    final opponents = [
      {'name': 'Alex Chen', 'avatar': '👨‍💻', 'level': 15, 'rating': 1250},
      {'name': 'Sarah Kim', 'avatar': '👩‍🎓', 'level': 12, 'rating': 1180},
      {'name': 'Mike Johnson', 'avatar': '👨‍🔬', 'level': 18, 'rating': 1320},
      {'name': 'Emma Wilson', 'avatar': '👩‍💼', 'level': 14, 'rating': 1210},
      {'name': 'David Brown', 'avatar': '👨‍🎓', 'level': 16, 'rating': 1280},
    ];

    final opponent = opponents[DateTime.now().millisecondsSinceEpoch % opponents.length];

    setState(() {
      _opponent = opponent;
      _battleState = 'battle';
      _currentQuestionIndex = 0;
      _playerScore = 0;
      _opponentScore = 0;
      _questionTimeLeft = 30;
      _questionAnswered = false;
      _showResult = false;
    });

    _startQuestionTimer();
    _simulateOpponentAnswers();
  }

  void _startQuestionTimer() {
    _questionTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _questionTimeLeft--;
      });

      if (_questionTimeLeft <= 0) {
        _questionTimer.cancel();
        _autoAnswer();
      }
    });
  }

  void _autoAnswer() {
    if (!_questionAnswered) {
      setState(() {
        _questionAnswered = true;
        _questionTimeLeft = 0;
      });

      _questionTimer.cancel();
      Future.delayed(Duration(seconds: 2), _showQuestionResult);
    }
  }

  void _selectAnswer(int answerIndex) {
    if (_questionAnswered) return;

    setState(() {
      _selectedAnswer = answerIndex.toString();
      _questionAnswered = true;
    });

    _questionTimer.cancel();
    Future.delayed(Duration(seconds: 1), _showQuestionResult);
  }

  void _showQuestionResult() {
    final currentQuestion = _questions[_currentQuestionIndex];
    final isCorrect = _selectedAnswer == currentQuestion['correctAnswer'].toString();
    final timeBonus = _questionTimeLeft * (currentQuestion['timeBonus'] / 30).round();

    if (isCorrect) {
      setState(() {
        _playerScore += (((currentQuestion['points'] as num).toInt() + timeBonus) as int);
      });
    }

    setState(() {
      _showResult = true;
    });

    Future.delayed(Duration(seconds: 3), _nextQuestion);
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _questionTimeLeft = 30;
        _questionAnswered = false;
        _showResult = false;
        _selectedAnswer = null;
      });
      _startQuestionTimer();
    } else {
      _endBattle();
    }
  }

  void _simulateOpponentAnswers() {
    // Simulate opponent answering questions with some delay
    Timer.periodic(Duration(seconds: 5), (timer) {
      if (_battleState == 'battle' && !_showResult) {
        final currentQuestion = _questions[_currentQuestionIndex];
        final shouldAnswer = DateTime.now().millisecondsSinceEpoch % 3 != 0; // 66% chance

        if (shouldAnswer && !_questionAnswered) {
          final isOpponentCorrect = DateTime.now().millisecondsSinceEpoch % 4 != 0; // 75% accuracy

          if (isOpponentCorrect) {
            setState(() {
              _opponentScore += (((currentQuestion['points'] as num).toInt() +
                  (DateTime.now().millisecondsSinceEpoch % 20).round()) as int);
            });
          }
        }
      }
    });
  }

  void _endBattle() {
    setState(() {
      _battleState = 'results';
      _battleComplete = true;
    });

    // Update stats based on result
    final won = _playerScore > _opponentScore;
    if (won) {
      _wins++;
      _currentStreak++;
      _bestStreak = _currentStreak > _bestStreak ? _currentStreak : _bestStreak;
      _totalPoints += _playerScore;
    } else {
      _currentStreak = 0;
    }
    _totalBattles++;
  }

  void _challengeFriend() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Challenge friends feature coming soon!')),
    );
  }

  void _viewLeaderboard() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Leaderboard feature coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF59E0B),
              Color(0xFFF8F9FE),
            ],
            stops: [0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_battleState) {
      case 'menu':
        return _buildMenu();
      case 'matchmaking':
        return _buildMatchmaking();
      case 'battle':
        return _buildBattle();
      case 'results':
        return _buildResults();
      default:
        return _buildMenu();
    }
  }

  Widget _buildMenu() {
    return Column(
      children: [
        // Header
        Container(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.emoji_events, color: Color(0xFFF59E0B), size: 24),
              ),
              SizedBox(width: 16),
              Text(
                'Quiz Battles',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // Stats Cards
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _buildStatCard('Battles', '$_totalBattles', Icons.sports_esports),
              SizedBox(width: 12),
              _buildStatCard('Wins', '$_wins', Icons.emoji_events),
              SizedBox(width: 12),
              _buildStatCard('Streak', '$_currentStreak', Icons.local_fire_department),
            ],
          ),
        ),

        SizedBox(height: 32),

        // Battle Modes
        Expanded(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Choose Battle Mode',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),

                SizedBox(height: 24),

                // Quick Match
                _buildBattleModeCard(
                  'Quick Match',
                  'Find a random opponent',
                  Icons.flash_on,
                  Color(0xFFF59E0B),
                  _startMatchmaking,
                ),

                SizedBox(height: 16),

                // Challenge Friend
                _buildBattleModeCard(
                  'Challenge Friend',
                  'Battle with someone you know',
                  Icons.person_add,
                  Color(0xFF6366F1),
                  _challengeFriend,
                ),

                SizedBox(height: 16),

                // Tournament
                _buildBattleModeCard(
                  'Tournament',
                  'Compete in tournaments',
                  Icons.celebration,
                  Color(0xFFEC4899),
                  () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tournaments coming soon!')),
                    );
                  },
                ),

                Spacer(),

                // Leaderboard button
                ElevatedButton.icon(
                  onPressed: _viewLeaderboard,
                  icon: Icon(Icons.leaderboard),
                  label: Text('View Leaderboard'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF59E0B),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMatchmaking() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Searching animation
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(60),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            children: [
              Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    strokeWidth: 6,
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
                  ),
                ),
              ),
              Center(
                child: Icon(
                  Icons.search,
                  size: 40,
                  color: Color(0xFFF59E0B),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 32),

        Text(
          'Finding Opponent...',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        SizedBox(height: 8),

        Text(
          'Search time: ${_searchTime}s',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.8),
          ),
        ),

        SizedBox(height: 8),

        Text(
          'Looking for players of similar skill level',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.6),
          ),
        ),

        SizedBox(height: 32),

        // Cancel button
        ElevatedButton(
          onPressed: () {
            _searchTimer.cancel();
            setState(() {
              _battleState = 'menu';
              _isSearching = false;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Color(0xFFF59E0B),
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text('Cancel Search'),
        ),
      ],
    );
  }

  Widget _buildBattle() {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Column(
      children: [
        // Header with scores
        Container(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              // Player score
              Expanded(
                child: _buildPlayerCard(
                  'You',
                  '👤',
                  _playerScore,
                  true,
                ),
              ),

              SizedBox(width: 16),

              // Question counter
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_currentQuestionIndex + 1}/${_questions.length}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ),

              SizedBox(width: 16),

              // Opponent score
              Expanded(
                child: _buildPlayerCard(
                  _opponent!['name'],
                  _opponent!['avatar'],
                  _opponentScore,
                  false,
                ),
              ),
            ],
          ),
        ),

        // Timer
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.timer,
                color: _questionTimeLeft <= 10 ? Color(0xFFEF4444) : Color(0xFF10B981),
                size: 24,
              ),
              SizedBox(width: 8),
              Text(
                '$_questionTimeLeft',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _questionTimeLeft <= 10 ? Color(0xFFEF4444) : Color(0xFF10B981),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),

        // Question
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                // Question text
                Text(
                  currentQuestion['question'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 24),

                // Answer options
                Expanded(
                  child: ListView.builder(
                    itemCount: currentQuestion['options'].length,
                    itemBuilder: (context, index) {
                      return _buildAnswerOption(index, currentQuestion);
                    },
                  ),
                ),

                // Question result (shown after answering)
                if (_showResult)
                  _buildQuestionResultWidget(currentQuestion),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerCard(String name, String avatar, int score, bool isPlayer) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPlayer ? Color(0xFFF59E0B) : Colors.transparent,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isPlayer ? Color(0xFFF59E0B) : Color(0xFF6B7280),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(avatar, style: TextStyle(fontSize: 16)),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '$score pts',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerOption(int index, Map<String, dynamic> question) {
    final isSelected = _selectedAnswer == index.toString();
    final isCorrect = question['correctAnswer'] == index;
    final showResult = _showResult;

    Color backgroundColor;
    if (showResult) {
      if (isCorrect) {
        backgroundColor = Color(0xFF10B981);
      } else if (isSelected && !isCorrect) {
        backgroundColor = Color(0xFFEF4444);
      } else {
        backgroundColor = Colors.white;
      }
    } else {
      backgroundColor = isSelected ? Color(0xFFF59E0B) : Colors.white;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: _questionAnswered ? null : () => _selectAnswer(index),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: showResult && !isCorrect && isSelected
              ? Colors.white
              : showResult && isCorrect
                  ? Colors.white
                  : isSelected
                      ? Colors.white
                      : AppColors.textPrimary,
          padding: EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: showResult && isCorrect
                  ? Color(0xFF10B981)
                  : showResult && !isCorrect && isSelected
                      ? Color(0xFFEF4444)
                      : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: showResult
                    ? Colors.transparent
                    : isSelected
                        ? Colors.white
                        : Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: showResult
                      ? Colors.transparent
                      : isSelected
                          ? Color(0xFFF59E0B)
                          : Color(0xFFF59E0B),
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index), // A, B, C, D
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: showResult
                        ? Colors.white
                        : isSelected
                            ? Color(0xFFF59E0B)
                            : Color(0xFFF59E0B),
                  ),
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                question['options'][index],
                style: TextStyle(fontSize: 14),
                textAlign: TextAlign.left,
              ),
            ),
            if (showResult && isCorrect)
              Icon(Icons.check_circle, color: Colors.white, size: 20)
            else if (showResult && !isCorrect && isSelected)
              Icon(Icons.cancel, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionResultWidget(Map<String, dynamic> question) {
    final isCorrect = _selectedAnswer == question['correctAnswer'].toString();
    final timeBonus = _questionTimeLeft * (question['timeBonus'] / 30).round();
    final totalPoints = isCorrect ? question['points'] + timeBonus : 0;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCorrect ? Color(0xFF10B981) : Color(0xFFEF4444),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            isCorrect ? Icons.check_circle : Icons.cancel,
            color: Colors.white,
            size: 32,
          ),
          SizedBox(height: 8),
          Text(
            isCorrect ? 'Correct!' : 'Incorrect',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          if (isCorrect) ...[
            SizedBox(height: 4),
            Text(
              '+$totalPoints points (${question['points']} + $timeBonus time bonus)',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ] else ...[
            SizedBox(height: 4),
            Text(
              'Correct answer: ${question['options'][question['correctAnswer']]}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResults() {
    final won = _playerScore > _opponentScore;

    return Column(
      children: [
        // Header
        Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                won ? Icons.celebration : Icons.sentiment_dissatisfied,
                size: 64,
                color: Colors.white,
              ),
              SizedBox(height: 16),
              Text(
                won ? 'Victory!' : 'Defeat',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                won ? 'Congratulations! You won the battle!' : 'Good game! Better luck next time!',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Final scores
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: _buildResultPlayerCard(
                  'You',
                  '👤',
                  _playerScore,
                  won,
                ),
              ),
              SizedBox(width: 16),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'VS',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: _buildResultPlayerCard(
                  _opponent!['name'],
                  _opponent!['avatar'],
                  _opponentScore,
                  !won,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),

        // Stats update
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                'Battle Complete!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildResultStat('Points Earned', '+$_playerScore', Color(0xFFF59E0B)),
                  _buildResultStat('New Streak', '$_currentStreak', Color(0xFF10B981)),
                  _buildResultStat('Total Battles', '$_totalBattles', Color(0xFF6366F1)),
                ],
              ),
            ],
          ),
        ),

        Spacer(),

        // Action buttons
        Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _battleState = 'menu';
                    _battleComplete = false;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFF59E0B),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text('Play Again'),
              ),

              SizedBox(height: 12),

              TextButton(
                onPressed: _challengeFriend,
                style: TextButton.styleFrom(
                  foregroundColor: Color(0xFFF59E0B),
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: Text('Challenge Friend'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResultPlayerCard(String name, String avatar, int score, bool isWinner) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: isWinner ? Color(0xFFF59E0B) : Colors.transparent,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isWinner ? Color(0xFFF59E0B) : Color(0xFF6B7280),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(avatar, style: TextStyle(fontSize: 20)),
            ),
          ),
          SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '$score pts',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFF59E0B),
            ),
          ),
          if (isWinner) ...[
            SizedBox(height: 4),
            Icon(Icons.emoji_events, color: Color(0xFFF59E0B), size: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildResultStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildBattleModeCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 16),
          ],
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
        ),
        child: Column(
          children: [
            Icon(icon, color: Color(0xFFF59E0B), size: 20),
            SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF59E0B),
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
}
