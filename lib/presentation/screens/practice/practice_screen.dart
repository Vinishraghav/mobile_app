import 'package:flutter/material.dart';
import 'questions_screen.dart';
import 'flashcards_screen.dart';
import 'quiz_battle_tab.dart';

/// PracticeScreen - Enhanced practice hub with multiple modes
///
/// Features:
/// - Interactive flashcards with spaced repetition
/// - Real-time quiz battles
/// - Tabbed interface for easy navigation
/// - Progress tracking and statistics
/// - 100+ demo flashcards
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice Hub'),
        backgroundColor: Color(0xFF10B981),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: [
            Tab(
              icon: Icon(Icons.quiz),
              text: 'Questions',
            ),
            Tab(
              icon: Icon(Icons.school),
              text: 'Flashcards',
            ),
            Tab(
              icon: Icon(Icons.emoji_events),
              text: 'Battles',
            ),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF10B981),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 0.7],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            // Questions Tab
            QuestionsScreen(),

            // Flashcards Tab
            FlashcardsScreen(),

            // Quiz Battles Tab
            QuizBattleTab(),
          ],
        ),
      ),
    );
  }
}
