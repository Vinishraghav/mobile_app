import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

/// LeaderboardEntry - Model for leaderboard rankings
class LeaderboardEntry {
  final int rank;
  final String name;
  final String avatar;
  final int winRate;
  final int totalWins;
  final int streak;
  final bool isYou;

  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.avatar,
    required this.winRate,
    required this.totalWins,
    required this.streak,
    this.isYou = false,
  });
}

/// LeaderboardScreen - Global rankings with podium and detailed stats
///
/// Features:
/// - Podium display for top 3 players
/// - Ranked list with detailed stats
/// - Time-based filters (Today, Week, All Time)
/// - Subject-specific leaderboards
/// - Your current position highlighted
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> with TickerProviderStateMixin {
  String _selectedFilter = 'All Time';
  String _selectedSubject = 'Global';

  final List<String> _timeFilters = ['Today', 'This Week', 'All Time'];
  final List<String> _subjectFilters = ['Global', 'Mathematics', 'Physics', 'Chemistry', 'Computer Science', 'Biology'];

  @override
  Widget build(BuildContext context) {
    final leaderboard = _getLeaderboardData();

    return Scaffold(
      appBar: AppBar(
        title: const Text('🏆 Leaderboard'),
        backgroundColor: const Color(0xFF9C27B0),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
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
        child: Column(
          children: [
            // Filters
            _buildFilters(),

            // Top 3 Podium
            _buildPodium(leaderboard),

            // Your Stats Card
            _buildYourStats(),

            // Ranked List
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FE),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    // Section Header
                    Container(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Text(
                            'Rankings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF9C27B0).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${leaderboard.length - 3}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF9C27B0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Rankings List
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: leaderboard.length - 3,
                        itemBuilder: (context, index) {
                          final entry = leaderboard[index + 3];
                          return _buildRankingCard(entry, index + 4);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Time Filter
          Row(
            children: [
              const Text(
                'Time:',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<String>(
                    value: _selectedFilter,
                    dropdownColor: const Color(0xFF9C27B0),
                    style: const TextStyle(color: Colors.white),
                    underline: Container(),
                    items: _timeFilters.map((filter) {
                      return DropdownMenuItem(
                        value: filter,
                        child: Text(filter),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => _selectedFilter = value!);
                    },
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Subject Filter
          Row(
            children: [
              const Text(
                'Subject:',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<String>(
                    value: _selectedSubject,
                    dropdownColor: const Color(0xFF9C27B0),
                    style: const TextStyle(color: Colors.white),
                    underline: Container(),
                    items: _subjectFilters.map((filter) {
                      return DropdownMenuItem(
                        value: filter,
                        child: Text(filter),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => _selectedSubject = value!);
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPodium(List<LeaderboardEntry> leaderboard) {
    final top3 = leaderboard.take(3).toList();

    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd Place
          if (top3.length > 1) _buildPodiumCard(top3[1], 2, 120),

          // 1st Place (Center, Tallest)
          if (top3.isNotEmpty) _buildPodiumCard(top3[0], 1, 160),

          // 3rd Place
          if (top3.length > 2) _buildPodiumCard(top3[2], 3, 100),
        ],
      ),
    );
  }

  Widget _buildPodiumCard(LeaderboardEntry entry, int position, double height) {
    final colors = {
      1: [const Color(0xFFFFD700), const Color(0xFFFFC107)], // Gold
      2: [const Color(0xFFC0C0C0), const Color(0xFFE0E0E0)], // Silver
      3: [const Color(0xFFCD7F32), const Color(0xFFD2B48C)], // Bronze
    };

    final gradient = colors[position] ?? [Colors.grey, Colors.grey.shade300];

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Avatar and Crown
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: gradient[0],
                    width: 3,
                  ),
                ),
                child: Center(
                  child: Text(
                    entry.avatar,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              if (position == 1)
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  child: const Text('👑', style: TextStyle(fontSize: 20)),
                ),
            ],
          ),

          const SizedBox(height: 8),

          // Podium Base
          Container(
            width: 80,
            height: height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: gradient[0].withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Rank Number
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      '$position',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: gradient[0],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Player Name
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    entry.name,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Stats
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        '${entry.winRate}%',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '${entry.totalWins}W',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3);
  }

  Widget _buildYourStats() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF9C27B0).withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF9C27B0).withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Center(
              child: Text('👤', style: TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Your Rank',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF9C27B0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '#12',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '68% Win Rate • 32 Wins • 5🔥 Streak',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Next: #11',
            style: TextStyle(
              fontSize: 12,
              color: const Color(0xFF9C27B0),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: -0.1);
  }

  Widget _buildRankingCard(LeaderboardEntry entry, int rank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: entry.isYou ? const Color(0xFF9C27B0).withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: entry.isYou
            ? Border.all(color: const Color(0xFF9C27B0).withOpacity(0.3))
            : Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          // Rank
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getRankColor(rank),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                entry.avatar,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Name and Stats
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      entry.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (entry.isYou) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF9C27B0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'YOU',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${entry.winRate}% Win Rate • ${entry.totalWins} Wins',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Streak
          if (entry.streak > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '🔥${entry.streak}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: -0.1);
  }

  Color _getRankColor(int rank) {
    if (rank <= 3) return const Color(0xFF9C27B0);
    if (rank <= 10) return const Color(0xFF2196F3);
    if (rank <= 25) return const Color(0xFF4CAF50);
    return const Color(0xFF6B7280);
  }

  List<LeaderboardEntry> _getLeaderboardData() {
    return [
      const LeaderboardEntry(
        rank: 1,
        name: 'Sarah Kim',
        avatar: 'S',
        winRate: 92,
        totalWins: 45,
        streak: 8,
      ),
      const LeaderboardEntry(
        rank: 2,
        name: 'Ravi Patel',
        avatar: 'R',
        winRate: 88,
        totalWins: 32,
        streak: 5,
      ),
      const LeaderboardEntry(
        rank: 3,
        name: 'Lisa Chen',
        avatar: 'L',
        winRate: 85,
        totalWins: 28,
        streak: 3,
      ),
      const LeaderboardEntry(
        rank: 4,
        name: 'Mike Johnson',
        avatar: 'M',
        winRate: 82,
        totalWins: 25,
        streak: 2,
      ),
      const LeaderboardEntry(
        rank: 5,
        name: 'Emma Wilson',
        avatar: 'E',
        winRate: 79,
        totalWins: 22,
        streak: 1,
      ),
      const LeaderboardEntry(
        rank: 6,
        name: 'Alex Brown',
        avatar: 'A',
        winRate: 76,
        totalWins: 19,
        streak: 4,
      ),
      const LeaderboardEntry(
        rank: 7,
        name: 'David Lee',
        avatar: 'D',
        winRate: 74,
        totalWins: 17,
        streak: 0,
      ),
      const LeaderboardEntry(
        rank: 8,
        name: 'Priya Singh',
        avatar: 'P',
        winRate: 71,
        totalWins: 15,
        streak: 2,
      ),
      const LeaderboardEntry(
        rank: 9,
        name: 'James Taylor',
        avatar: 'J',
        winRate: 69,
        totalWins: 13,
        streak: 1,
      ),
      const LeaderboardEntry(
        rank: 10,
        name: 'Anna Martinez',
        avatar: 'A',
        winRate: 67,
        totalWins: 11,
        streak: 0,
      ),
      // Your position
      const LeaderboardEntry(
        rank: 12,
        name: 'You',
        avatar: '👤',
        winRate: 68,
        totalWins: 32,
        streak: 5,
        isYou: true,
      ),
    ];
  }
}
