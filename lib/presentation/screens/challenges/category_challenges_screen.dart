import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/index.dart';

/// CategoryChallengesScreen - Challenges filtered by category
///
/// Features:
/// - Category header with description
/// - Filter options (difficulty, duration, popularity)
/// - Challenge cards with category-specific styling
/// - Search functionality
/// - Sort options
/// - Demo challenges for each category
class CategoryChallengesScreen extends StatefulWidget {
  final String category;

  const CategoryChallengesScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryChallengesScreen> createState() => _CategoryChallengesScreenState();
}

class _CategoryChallengesScreenState extends State<CategoryChallengesScreen> {
  String _selectedDifficulty = 'All';
  String _selectedDuration = 'All';
  String _selectedSort = 'Popular';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _difficulties = ['All', 'Beginner', 'Easy', 'Medium', 'Hard', 'Advanced'];
  final List<String> _durations = ['All', '1-3 days', '1 week', '2 weeks', '1 month', 'Ongoing'];
  final List<String> _sortOptions = ['Popular', 'Newest', 'Points', 'Difficulty', 'Duration'];

  late List<Map<String, dynamic>> _allChallenges;
  late List<Map<String, dynamic>> _filteredChallenges;

  @override
  void initState() {
    super.initState();
    _allChallenges = _getCategoryChallenges();
    _filteredChallenges = _allChallenges;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getCategoryChallenges() {
    final baseChallenges = [
      // Coding Challenges
      {
        'title': '30 Days of LeetCode',
        'description': 'Solve one coding problem daily from LeetCode for 30 days',
        'difficulty': 'Medium',
        'points': 500,
        'duration': '1 month',
        'participants': 2847,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['algorithms', 'problem-solving', 'leetcode'],
        'requirements': ['Solve 1 problem daily', 'Use any programming language', 'Share your solution approach'],
        'tips': ['Start with easy problems', 'Focus on understanding the solution', 'Practice regularly'],
        'comments': [
          {'user': 'Alex C.', 'avatar': 'AC', 'comment': 'Great way to build consistency!', 'time': '3h ago'},
          {'user': 'Sarah M.', 'avatar': 'SM', 'comment': 'Helped me land my dream job!', 'time': '1d ago'},
        ],
      },
      {
        'title': 'JavaScript Mastery Challenge',
        'description': 'Master advanced JavaScript concepts through practical projects',
        'difficulty': 'Hard',
        'points': 750,
        'duration': '2 weeks',
        'participants': 1234,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['javascript', 'frontend', 'advanced'],
        'requirements': ['Build 5 projects', 'Use modern JS features', 'Write clean code'],
        'tips': ['Focus on ES6+ features', 'Practice with real-world examples', 'Get code reviewed'],
        'comments': [
          {'user': 'Mike R.', 'avatar': 'MR', 'comment': 'Perfect for interview preparation!', 'time': '5h ago'},
        ],
      },

      // Learning Challenges
      {
        'title': 'Speed Reading Challenge',
        'description': 'Improve your reading speed and comprehension skills',
        'difficulty': 'Easy',
        'points': 200,
        'duration': '1 week',
        'participants': 3456,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['reading', 'productivity', 'learning'],
        'requirements': ['Read for 30 minutes daily', 'Practice speed reading techniques', 'Track your progress'],
        'tips': ['Use a pointer while reading', 'Eliminate subvocalization', 'Practice with varied content'],
        'comments': [
          {'user': 'Emma L.', 'avatar': 'EL', 'comment': 'Doubled my reading speed!', 'time': '2d ago'},
        ],
      },

      // Social Challenges
      {
        'title': 'Community Helper Challenge',
        'description': 'Help 10 fellow students with their questions and problems',
        'difficulty': 'Easy',
        'points': 300,
        'duration': '1 week',
        'participants': 1876,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['community', 'helping', 'social'],
        'requirements': ['Answer 10 questions', 'Be helpful and respectful', 'Follow community guidelines'],
        'tips': ['Be patient and understanding', 'Provide clear explanations', 'Encourage learning'],
        'comments': [
          {'user': 'David K.', 'avatar': 'DK', 'comment': 'Great way to give back to the community!', 'time': '1d ago'},
        ],
      },

      // Goal Challenges
      {
        'title': 'Daily Goal Achievement',
        'description': 'Set and achieve meaningful daily goals for 21 days',
        'difficulty': 'Beginner',
        'points': 400,
        'duration': '3 weeks',
        'participants': 5432,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['goals', 'productivity', 'self-improvement'],
        'requirements': ['Set daily goals', 'Track your progress', 'Reflect on achievements'],
        'tips': ['Start with small, achievable goals', 'Be specific and measurable', 'Celebrate every win'],
        'comments': [
          {'user': 'Lisa W.', 'avatar': 'LW', 'comment': 'Changed my productivity habits completely!', 'time': '3d ago'},
        ],
      },

      // Speed Challenges
      {
        'title': 'Typing Speed Challenge',
        'description': 'Improve your typing speed to 60+ WPM in 30 days',
        'difficulty': 'Medium',
        'points': 250,
        'duration': '1 month',
        'participants': 2156,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['typing', 'speed', 'productivity'],
        'requirements': ['Practice daily for 15 minutes', 'Track your WPM', 'Maintain accuracy above 95%'],
        'tips': ['Focus on accuracy first', 'Use proper finger positioning', 'Practice regularly'],
        'comments': [
          {'user': 'Tom B.', 'avatar': 'TB', 'comment': 'Went from 30 to 70 WPM!', 'time': '1w ago'},
        ],
      },

      // Quiz Challenges
      {
        'title': 'Daily Quiz Master',
        'description': 'Complete 30 daily quizzes across different subjects',
        'difficulty': 'Easy',
        'points': 350,
        'duration': '1 month',
        'participants': 3876,
        'progress': 0.0,
        'isJoined': false,
        'tags': ['quiz', 'knowledge', 'daily practice'],
        'requirements': ['Complete 1 quiz daily', 'Score above 80%', 'Cover different subjects'],
        'tips': ['Review wrong answers', 'Focus on weak areas', 'Practice consistently'],
        'comments': [
          {'user': 'Anna P.', 'avatar': 'AP', 'comment': 'Fun way to learn new things every day!', 'time': '4d ago'},
        ],
      },
    ];

    // Filter challenges based on category
    switch (widget.category) {
      case 'Coding':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('algorithms') ||
          (challenge['tags'] as List<String>).contains('javascript') ||
          (challenge['tags'] as List<String>).contains('frontend')).toList();
      case 'Learning':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('reading') ||
          (challenge['tags'] as List<String>).contains('productivity') ||
          (challenge['tags'] as List<String>).contains('learning')).toList();
      case 'Social':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('community') ||
          (challenge['tags'] as List<String>).contains('helping') ||
          (challenge['tags'] as List<String>).contains('social')).toList();
      case 'Goals':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('goals') ||
          (challenge['tags'] as List<String>).contains('self-improvement')).toList();
      case 'Speed':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('speed') ||
          (challenge['tags'] as List<String>).contains('typing')).toList();
      case 'Quiz':
        return baseChallenges.where((challenge) =>
          (challenge['tags'] as List<String>).contains('quiz') ||
          (challenge['tags'] as List<String>).contains('knowledge')).toList();
      default:
        return baseChallenges;
    }
  }

  void _filterChallenges() {
    setState(() {
      _filteredChallenges = _allChallenges.where((challenge) {
        final matchesSearch = _searchController.text.isEmpty ||
            (challenge['title'] as String).toLowerCase().contains(_searchController.text.toLowerCase()) ||
            (challenge['description'] as String).toLowerCase().contains(_searchController.text.toLowerCase()) ||
            (challenge['tags'] as List<String>).any((tag) => tag.toLowerCase().contains(_searchController.text.toLowerCase()));

        final matchesDifficulty = _selectedDifficulty == 'All' || challenge['difficulty'] == _selectedDifficulty;
        final matchesDuration = _selectedDuration == 'All' || challenge['duration'] == _selectedDuration;

        return matchesSearch && matchesDifficulty && matchesDuration;
      }).toList();

      // Apply sorting
      switch (_selectedSort) {
        case 'Newest':
          _filteredChallenges.sort((a, b) => b['participants'].compareTo(a['participants']));
          break;
        case 'Points':
          _filteredChallenges.sort((a, b) => b['points'].compareTo(a['points']));
          break;
        case 'Difficulty':
          _filteredChallenges.sort((a, b) => _getDifficultyOrder(a['difficulty']).compareTo(_getDifficultyOrder(b['difficulty'])));
          break;
        case 'Duration':
          _filteredChallenges.sort((a, b) => _getDurationOrder(a['duration']).compareTo(_getDurationOrder(b['duration'])));
          break;
        case 'Popular':
        default:
          _filteredChallenges.sort((a, b) => b['participants'].compareTo(a['participants']));
          break;
      }
    });
  }

  int _getDifficultyOrder(String difficulty) {
    switch (difficulty) {
      case 'Beginner': return 1;
      case 'Easy': return 2;
      case 'Medium': return 3;
      case 'Hard': return 4;
      case 'Advanced': return 5;
      default: return 0;
    }
  }

  int _getDurationOrder(String duration) {
    switch (duration) {
      case '1-3 days': return 1;
      case '1 week': return 2;
      case '2 weeks': return 3;
      case '1 month': return 4;
      case 'Ongoing': return 5;
      default: return 0;
    }
  }

  void _handleChallengeTap(Map<String, dynamic> challenge) {
    CustomToast.show(
      context,
      '🚧 ${challenge['title']} details coming soon! Join this ${widget.category.toLowerCase()} challenge',
      ToastType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category} Challenges'),
        backgroundColor: Color(0xFFF59E0B),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () => _showFiltersBottomSheet(),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF59E0B),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 0.7],
          ),
        ),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xFFF8F9FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: Column(
              children: [
                // Search and Sort
                Container(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Color(0xFFF59E0B).withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => _filterChallenges(),
                          decoration: InputDecoration(
                            hintText: 'Search ${widget.category.toLowerCase()} challenges...',
                            prefixIcon: Icon(Icons.search, color: Color(0xFFF59E0B)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                      ),

                      SizedBox(height: 16),

                      // Quick Filters
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildQuickFilter('All', _selectedDifficulty == 'All'),
                            SizedBox(width: 8),
                            _buildQuickFilter('Beginner', _selectedDifficulty == 'Beginner'),
                            SizedBox(width: 8),
                            _buildQuickFilter('Medium', _selectedDifficulty == 'Medium'),
                            SizedBox(width: 8),
                            _buildQuickFilter('Hard', _selectedDifficulty == 'Hard'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Results Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_filteredChallenges.length} challenges found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      DropdownButton<String>(
                        value: _selectedSort,
                        onChanged: (value) {
                          setState(() => _selectedSort = value!);
                          _filterChallenges();
                        },
                        items: _sortOptions.map((option) {
                          return DropdownMenuItem(
                            value: option,
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                        underline: SizedBox(),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                // Challenges List
                Expanded(
                  child: _filteredChallenges.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          itemCount: _filteredChallenges.length,
                          itemBuilder: (context, index) {
                            final challenge = _filteredChallenges[index];
                            return _buildChallengeCard(challenge, index);
                          },
                        ),
                ),

                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickFilter(String text, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() => _selectedDifficulty = isSelected ? 'All' : text);
        _filterChallenges();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFF59E0B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  void _showFiltersBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter Challenges',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 24),

            // Difficulty Filter
            Text(
              'Difficulty',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _difficulties.map((difficulty) => FilterChip(
                label: Text(difficulty),
                selected: _selectedDifficulty == difficulty,
                onSelected: (selected) {
                  setState(() => _selectedDifficulty = selected ? difficulty : 'All');
                },
                backgroundColor: Colors.white,
                selectedColor: Color(0xFFF59E0B).withOpacity(0.1),
                checkmarkColor: Color(0xFFF59E0B),
              )).toList(),
            ),

            SizedBox(height: 24),

            // Duration Filter
            Text(
              'Duration',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _durations.map((duration) => FilterChip(
                label: Text(duration),
                selected: _selectedDuration == duration,
                onSelected: (selected) {
                  setState(() => _selectedDuration = selected ? duration : 'All');
                },
                backgroundColor: Colors.white,
                selectedColor: Color(0xFFF59E0B).withOpacity(0.1),
                checkmarkColor: Color(0xFFF59E0B),
              )).toList(),
            ),

            SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _filterChallenges();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFF59E0B),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Apply Filters'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeCard(Map<String, dynamic> challenge, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFF59E0B).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                Expanded(
                  child: Text(
                    challenge['title'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getDifficultyColor(challenge['difficulty']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    challenge['difficulty'],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: _getDifficultyColor(challenge['difficulty']),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8),

            // Description
            Text(
              challenge['description'],
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),

            SizedBox(height: 12),

            // Tags
            Wrap(
              spacing: 8,
              children: (challenge['tags'] as List<String>).take(3).map<Widget>((tag) => Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              )).toList(),
            ),

            SizedBox(height: 12),

            // Bottom Row
            Row(
              children: [
                // Stats
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.people, size: 14, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Text(
                        '${challenge['participants']}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(width: 16),
                      Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Text(
                        challenge['duration'],
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Points and Action
                Row(
                  children: [
                    Text(
                      '${challenge['points']} 🏅',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF59E0B),
                      ),
                    ),
                    SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () => _handleChallengeTap(challenge),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: challenge['isJoined'] ? Color(0xFF10B981) : Color(0xFFF59E0B),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        challenge['isJoined'] ? 'Continue' : 'Join',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: -0.1);
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return Color(0xFF10B981);
      case 'Easy':
        return Color(0xFF10B981);
      case 'Medium':
        return Color(0xFFF59E0B);
      case 'Hard':
        return Color(0xFFEF4444);
      case 'Advanced':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: AppColors.gray400),
          SizedBox(height: 16),
          Text(
            'No challenges found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your filters or search terms',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
