import 'package:flutter/material.dart';

/// InterviewPrepScreen - Mock interview preparation screen
///
/// Features:
/// - Interview tips and guides
/// - Mock interview practice
/// - Common questions and answers
class InterviewPrepScreen extends StatelessWidget {
  const InterviewPrepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interview Prep'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey[50],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9D8CFF), Color(0xFF8B7AE8)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🚀 Ace Your Interviews',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Master the art of interviewing with our comprehensive preparation guide',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Preparation Sections
              _buildSection(
                title: 'Common Questions',
                icon: Icons.question_answer,
                children: [
                  _buildTipCard(
                    'Tell me about yourself',
                    'Keep it professional, highlight relevant experience, and show enthusiasm for the role.',
                  ),
                  _buildTipCard(
                    'What are your strengths?',
                    'Choose 2-3 relevant strengths and back them up with examples from your experience.',
                  ),
                  _buildTipCard(
                    'Why do you want this job?',
                    'Show research about the company and connect your goals with their mission.',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildSection(
                title: 'Technical Preparation',
                icon: Icons.code,
                children: [
                  _buildTipCard(
                    'Review Data Structures & Algorithms',
                    'Practice common problems on LeetCode, HackerRank, or similar platforms.',
                  ),
                  _buildTipCard(
                    'System Design Questions',
                    'Be ready to discuss high-level architecture for systems you\'ve worked on.',
                  ),
                  _buildTipCard(
                    'Language-Specific Questions',
                    'Review concepts specific to your programming languages and frameworks.',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _buildSection(
                title: 'Behavioral Tips',
                icon: Icons.people,
                children: [
                  _buildTipCard(
                    'Use STAR Method',
                    'Situation, Task, Action, Result - structure your behavioral examples clearly.',
                  ),
                  _buildTipCard(
                    'Show Growth Mindset',
                    'Discuss challenges you\'ve overcome and lessons learned from failures.',
                  ),
                  _buildTipCard(
                    'Ask Good Questions',
                    'Prepare thoughtful questions about team culture, growth opportunities, and challenges.',
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Practice Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.play_circle_filled,
                      size: 48,
                      color: Color(0xFF5B6EFF),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Mock Interview Practice',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Practice with AI-powered mock interviews tailored to your target role',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Implement mock interview feature
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B6EFF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Start Practice Session',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF5B6EFF),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTipCard(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
