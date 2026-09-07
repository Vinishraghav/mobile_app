import 'package:flutter/material.dart';

/// FlashcardWidget - Individual flashcard component with swipe gestures
///
/// Features:
/// - Swipe-to-flip animation
/// - Know/Review buttons
/// - Progress indicators
/// - Accessibility support
class FlashcardWidget extends StatefulWidget {
  final Map<String, dynamic> card;
  final VoidCallback onKnow;
  final VoidCallback onReview;
  final bool showAnswer;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.onKnow,
    required this.onReview,
    this.showAnswer = false,
  });

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with TickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  bool _isFlipped = false;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _flipAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOut,
    ));

    if (widget.showAnswer) {
      _flipController.forward();
      _isFlipped = true;
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_isFlipped) {
      _flipController.reverse();
      _isFlipped = false;
    } else {
      _flipController.forward();
      _isFlipped = true;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return Color(0xFF10B981);
      case 'medium':
        return Color(0xFFF59E0B);
      case 'hard':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flipCard,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value * 3.14159;
          final isFrontVisible = angle < 3.14159 / 2;

          return Transform(
            transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(angle),
            alignment: Alignment.center,
            child: Container(
              width: double.infinity,
              height: 300,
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
                border: Border.all(
                  color: _getDifficultyColor(widget.card['difficulty'] ?? 'Medium'),
                  width: 2,
                ),
              ),
              child: Transform(
                transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(isFrontVisible ? 0 : 3.14159),
                alignment: Alignment.center,
                child: _buildCardContent(isFrontVisible),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardContent(bool isFront) {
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
                  widget.card['subject'] ?? 'General',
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
                  color: _getDifficultyColor(widget.card['difficulty'] ?? 'Medium').withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.card['difficulty'] ?? 'Medium',
                  style: TextStyle(
                    fontSize: 12,
                    color: _getDifficultyColor(widget.card['difficulty'] ?? 'Medium'),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Card content
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Text(
                  isFront ? (widget.card['front'] ?? 'Question') : (widget.card['back'] ?? 'Answer'),
                  style: TextStyle(
                    fontSize: isFront ? 18 : 16,
                    fontWeight: isFront ? FontWeight.w600 : FontWeight.normal,
                    color: Color(0xFF1F2937),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          // Action buttons (only show on back)
          if (!isFront)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: widget.onReview,
                    icon: Icon(Icons.close, size: 18),
                    label: Text('Need Review'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF59E0B),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: widget.onKnow,
                    icon: Icon(Icons.check, size: 18),
                    label: Text('Got it!'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),

          // Flip instruction
          if (isFront)
            Text(
              'Tap to reveal answer',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
              ),
            ),
        ],
      ),
    );
  }
}
