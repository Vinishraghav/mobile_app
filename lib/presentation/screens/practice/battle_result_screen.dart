import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

/// BattleResultScreen - Epic victory/defeat screen with animations
///
/// Features:
/// - Trophy animations for victory
/// - Medal animations for defeat
/// - Detailed stats comparison
/// - XP and coins rewards
/// - Achievement unlocks
/// - Action buttons for next battle
class BattleResultScreen extends StatefulWidget {
  final Map<String, dynamic> battleData;

  const BattleResultScreen({
    super.key,
    required this.battleData,
  });

  @override
  State<BattleResultScreen> createState() => _BattleResultScreenState();
}

class _BattleResultScreenState extends State<BattleResultScreen> with TickerProviderStateMixin {
  late AnimationController _trophyController;
  late AnimationController _confettiController;
  late Animation<double> _trophyAnimation;
  late Animation<double> _scaleAnimation;

  bool _showStats = false;
  bool _showRewards = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startVictorySequence();
  }

  void _setupAnimations() {
    _trophyController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _trophyAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 1.2).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.2, end: 1.0).chain(CurveTween(curve: Curves.bounceOut)),
        weight: 40,
      ),
    ]).animate(_trophyController);

    _scaleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _trophyController,
      curve: Curves.elasticOut,
    ));
  }

  void _startVictorySequence() {
    // Start trophy animation
    _trophyController.forward();

    // Show stats after trophy animation
    Future.delayed(const Duration(milliseconds: 1500), () {
      setState(() => _showStats = true);
    });

    // Show rewards after stats
    Future.delayed(const Duration(milliseconds: 2500), () {
      setState(() => _showRewards = true);
      _confettiController.forward();
    });
  }

  @override
  void dispose() {
    _trophyController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  bool get _isVictory => widget.battleData['playerScore'] > widget.battleData['opponentScore'];

  Widget _buildVictoryTrophy() {
    return AnimatedBuilder(
      animation: _trophyAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _trophyAnimation.value,
          child: Transform.rotate(
            angle: _trophyAnimation.value * 0.1,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFC107)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.yellow.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.emoji_events,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDefeatMedal() {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFC0C0C0), Color(0xFFE0E0E0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: const Icon(
              Icons.workspace_premium,
              size: 50,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultTitle() {
    return AnimatedOpacity(
      opacity: _showStats ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Text(
        _isVictory ? 'VICTORY!' : 'DEFEAT',
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: _isVictory ? Colors.green : Colors.red,
        ),
      ),
    );
  }

  Widget _buildStatsComparison() {
    return AnimatedOpacity(
      opacity: _showStats ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            // Final Scores
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Your Score',
                    '${widget.battleData['playerScore']}',
                    Colors.blue,
                    Icons.person,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Opponent',
                    '${widget.battleData['opponentScore']}',
                    Colors.orange,
                    Icons.person_outline,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Accuracy
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Accuracy',
                    '${widget.battleData['correctAnswers']}/${widget.battleData['questions']} (${((widget.battleData['correctAnswers'] / widget.battleData['questions']) * 100).round()}%)',
                    Colors.green,
                    Icons.precision_manufacturing,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Avg Time',
                    '18s',
                    Colors.purple,
                    Icons.timer,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Opponent stats
            _buildStatCard(
              'Fastest Answer',
              '8s',
              Colors.amber,
              Icons.flash_on,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRewards() {
    return AnimatedOpacity(
      opacity: _showRewards ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isVictory
                ? [Colors.green.withOpacity(0.1), Colors.blue.withOpacity(0.1)]
                : [Colors.red.withOpacity(0.1), Colors.orange.withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isVictory ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            const Text(
              '🎉 Battle Rewards',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildRewardItem('XP', '+50', Icons.star, Colors.amber),
                _buildRewardItem('Coins', '+30', Icons.monetization_on, Colors.green),
                _buildRewardItem('Streak', '+1', Icons.local_fire_department, Colors.red),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _isVictory ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _isVictory ? '🏆 Achievement: "Victory Streak" Unlocked!' : '💪 Keep practicing for your next victory!',
                style: TextStyle(
                  fontSize: 14,
                  color: _isVictory ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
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
            color: color.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Start rematch
                    context.pop(); // Go back to lobby
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF9C27B0),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('🔄 Rematch'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => context.push('/battle/leaderboard'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF9C27B0),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xFF9C27B0)),
                    ),
                  ),
                  child: const Text('🏆 Leaderboard'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                context.pop(); // Go back to battle lobby
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.textSecondary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Back to Battles',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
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
              const Color(0xFF9C27B0),
              const Color(0xFFF8F9FE),
            ],
            stops: [0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with back button
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                    const Spacer(),
                    Text(
                      'Battle Results',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),

              // Main content
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 40),

                      // Trophy/Medal
                      _isVictory ? _buildVictoryTrophy() : _buildDefeatMedal(),

                      const SizedBox(height: 30),

                      // Result Title
                      _buildResultTitle(),

                      const SizedBox(height: 20),

                      // Opponent Info
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Center(
                                child: Text(
                                  widget.battleData['opponent']['avatar'],
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.battleData['opponent']['name'],
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    'Level ${widget.battleData['opponent']['level']} • ${widget.battleData['opponent']['winRate']}% Win Rate',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${widget.battleData['opponentScore']}',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: _isVictory ? AppColors.textSecondary : Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Stats Comparison
                      _buildStatsComparison(),

                      // Rewards
                      _buildRewards(),

                      // Action Buttons
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
