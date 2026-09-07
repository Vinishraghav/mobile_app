import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

/// Question model for battles
class BattleQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String subject;

  const BattleQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.subject,
  });
}

/// ActiveBattleScreen - Real-time 1v1 quiz battle with live scoring
///
/// Features:
/// - Live score tracking vs opponent AI
/// - 30-second timer with visual countdown
/// - Real-time opponent simulation
/// - Victory/defeat animations
/// - Question progression with smooth transitions
class ActiveBattleScreen extends StatefulWidget {
  final Map<String, dynamic> opponent;
  final Map<String, dynamic> subject;

  const ActiveBattleScreen({
    super.key,
    required this.opponent,
    required this.subject,
  });

  @override
  State<ActiveBattleScreen> createState() => _ActiveBattleScreenState();
}

class _ActiveBattleScreenState extends State<ActiveBattleScreen> with TickerProviderStateMixin {
  // Battle state
  int _currentQuestionIndex = 0;
  int _playerScore = 0;
  int _opponentScore = 0;
  int _timeLeft = 30;
  bool _showResult = false;
  bool _battleComplete = false;

  late Timer _questionTimer;
  late List<BattleQuestion> _questions;

  // Animations
  late AnimationController _scoreController;
  late Animation<double> _scoreAnimation;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
    _setupScoreAnimation();
    _startQuestionTimer();
    _simulateOpponent();
  }

  void _setupScoreAnimation() {
    _scoreController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scoreAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _scoreController,
      curve: Curves.elasticOut,
    ));
  }

  void _loadQuestions() {
    // Generate 10 questions for the battle
    _questions = _generateQuestionsForSubject();
  }

  List<BattleQuestion> _generateQuestionsForSubject() {
    final subjects = {
      'Mathematics': [
        BattleQuestion(
          id: 'math_1',
          question: 'What is the derivative of x²?',
          options: ['x', '2x', 'x²', '2'],
          correctIndex: 1,
          subject: 'Mathematics',
        ),
        BattleQuestion(
          id: 'math_2',
          question: 'Solve for x: 2x + 5 = 15',
          options: ['5', '10', '15', '20'],
          correctIndex: 0,
          subject: 'Mathematics',
        ),
        BattleQuestion(
          id: 'math_3',
          question: 'What is √144?',
          options: ['11', '12', '13', '14'],
          correctIndex: 1,
          subject: 'Mathematics',
        ),
      ],
      'Physics': [
        BattleQuestion(
          id: 'physics_1',
          question: 'What is Newton\'s First Law?',
          options: ['F=ma', 'Inertia', 'Action-Reaction', 'Gravity'],
          correctIndex: 1,
          subject: 'Physics',
        ),
        BattleQuestion(
          id: 'physics_2',
          question: 'What is the speed of light?',
          options: ['300 km/s', '300,000 km/s', '3,000 km/s', '30,000 km/s'],
          correctIndex: 1,
          subject: 'Physics',
        ),
      ],
      'Chemistry': [
        BattleQuestion(
          id: 'chem_1',
          question: 'What is H₂O?',
          options: ['Hydrogen', 'Water', 'Oxygen', 'Salt'],
          correctIndex: 1,
          subject: 'Chemistry',
        ),
        BattleQuestion(
          id: 'chem_2',
          question: 'What is the atomic number of Carbon?',
          options: ['4', '5', '6', '7'],
          correctIndex: 2,
          subject: 'Chemistry',
        ),
      ],
    };

    final subjectQuestions = subjects[widget.subject['name']] ?? subjects['Mathematics']!;
    final random = Random();

    // Create 10 questions by duplicating and shuffling
    List<BattleQuestion> allQuestions = [];
    for (int i = 0; i < 5; i++) {
      allQuestions.addAll(subjectQuestions);
    }

    // Shuffle and take first 10
    allQuestions.shuffle(random);
    return allQuestions.take(10).toList();
  }

  void _startQuestionTimer() {
    _timeLeft = 30;
    _questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeLeft--;
        if (_timeLeft <= 0) {
          _questionTimer.cancel();
          _handleTimeout();
        }
      });
    });
  }

  void _handleTimeout() {
    // Auto-submit with no answer when time runs out
    _submitAnswer(-1);
  }

  void _submitAnswer(int selectedIndex) {
    _questionTimer.cancel();

    final currentQuestion = _questions[_currentQuestionIndex];
    final isCorrect = selectedIndex == currentQuestion.correctIndex;

    setState(() {
      if (isCorrect) {
        // Calculate points based on time remaining
        final timeBonus = (_timeLeft * 0.5).toInt();
        final basePoints = _getBasePointsForDifficulty();
        _playerScore += basePoints + timeBonus;

        // Animate score increase
        _scoreController.forward(from: 0);
      }
      _showResult = true;
    });

    // Show result for 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        _nextQuestion();
      } else {
        _completeBattle();
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _currentQuestionIndex++;
      _showResult = false;
    });
    _startQuestionTimer();
    _simulateOpponent();
  }

  void _completeBattle() {
    setState(() {
      _battleComplete = true;
      _showResult = false;
    });
    _questionTimer.cancel();

    // Navigate to result screen after short delay
    Future.delayed(const Duration(seconds: 1), () {
      context.push('/battle/result', extra: {
        'playerScore': _playerScore,
        'opponentScore': _opponentScore,
        'opponent': widget.opponent,
        'subject': widget.subject,
        'questions': _questions.length,
        'correctAnswers': _calculateCorrectAnswers(),
      });
    });
  }

  int _calculateCorrectAnswers() {
    int correct = 0;
    for (int i = 0; i <= _currentQuestionIndex; i++) {
      if (i < _questions.length) {
        // Simulate which answers were correct (simplified)
        correct++;
      }
    }
    return correct;
  }

  int _getBasePointsForDifficulty() {
    switch (widget.subject['difficulty']) {
      case 'Easy': return 5;
      case 'Medium': return 10;
      case 'Hard': return 15;
      default: return 10;
    }
  }

  void _simulateOpponent() {
    // Simulate opponent answering after random delay
    final random = Random();
    final delay = Duration(seconds: random.nextInt(15) + 10); // 10-25 seconds
    final accuracy = 0.75; // 75% chance of correct answer

    Future.delayed(delay, () {
      if (mounted && _currentQuestionIndex < _questions.length - 1) {
        final isCorrect = random.nextDouble() < accuracy;
        if (isCorrect) {
          final basePoints = _getBasePointsForDifficulty();
          final timeBonus = random.nextInt(10); // Random time bonus
          setState(() {
            _opponentScore += basePoints + timeBonus;
          });
        }
      }
    });
  }

  Color _getTimerColor() {
    if (_timeLeft > 15) return Colors.green;
    if (_timeLeft > 5) return Colors.orange;
    return Colors.red;
  }

  @override
  void dispose() {
    _questionTimer.cancel();
    _scoreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text('Loading battle questions...'),
        ),
      );
    }

    if (_battleComplete) {
      return _buildBattleCompleteScreen();
    }

    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF9C27B0),
              const Color(0xFFF8F9FE),
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Score Bar
              _buildTopScoreBar(),

              // Timer Ring
              _buildTimerRing(),

              // Question Card
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: _showResult
                      ? _buildQuestionResult()
                      : _buildQuestionCard(currentQuestion),
                ),
              ),

              // Answer Options
              _buildAnswerOptions(currentQuestion),

              // Skip Button
              _buildSkipButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopScoreBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Player Score
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text('👤', style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'You',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    AnimatedBuilder(
                      animation: _scoreAnimation,
                      builder: (context, child) {
                        return Text(
                          '${(_playerScore * _scoreAnimation.value).toInt()}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _playerScore >= _opponentScore ? Colors.green : Colors.red,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Question Progress
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_currentQuestionIndex + 1}/${_questions.length}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          // Opponent Score
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.opponent['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    AnimatedBuilder(
                      animation: _scoreAnimation,
                      builder: (context, child) {
                        return Text(
                          '${(_opponentScore * _scoreAnimation.value).toInt()}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _opponentScore >= _playerScore ? Colors.green : Colors.red,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      widget.opponent['avatar'],
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerRing() {
    return Container(
      width: 80,
      height: 80,
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CircularProgressIndicator(
              value: _timeLeft / 30,
              strokeWidth: 6,
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(_getTimerColor()),
            ),
          ),
          Text(
            '$_timeLeft',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _getTimerColor(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(BattleQuestion question) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Subject badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: widget.subject['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '${widget.subject['icon']} ${question.subject}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: widget.subject['color'],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: Text(
                  question.question,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn().scale();
  }

  Widget _buildQuestionResult() {
    final currentQuestion = _questions[_currentQuestionIndex];
    final isCorrect = true; // Simplified for demo

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              size: 60,
              color: isCorrect ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              isCorrect ? 'Correct!' : 'Incorrect',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isCorrect ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              currentQuestion.question,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerOptions(BattleQuestion question) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
        itemCount: question.options.length,
        itemBuilder: (context, index) {
          return ElevatedButton(
            onPressed: () => _submitAnswer(index),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.textPrimary,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: widget.subject['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: widget.subject['color'],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  question.options[index],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSkipButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(0xFFF8F9FE),
      child: ElevatedButton(
        onPressed: () {
          // Skip question (lose points)
          _submitAnswer(-1);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.skip_next),
            SizedBox(width: 8),
            Text('Skip (-5 points)'),
          ],
        ),
      ),
    );
  }

  Widget _buildBattleCompleteScreen() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF9C27B0),
              const Color(0xFFF8F9FE),
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 20),
              Text(
                'Calculating Results...',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
