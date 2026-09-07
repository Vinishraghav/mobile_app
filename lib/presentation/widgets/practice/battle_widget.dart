import 'package:flutter/material.dart';

/// BattleWidget - Individual battle component for quiz battles
///
/// Features:
/// - Opponent info display
/// - Live scoring
/// - Timer visualization
/// - Battle status indicators
class BattleWidget extends StatefulWidget {
  final Map<String, dynamic> battle;
  final VoidCallback onJoin;
  final VoidCallback onWatch;

  const BattleWidget({
    super.key,
    required this.battle,
    required this.onJoin,
    required this.onWatch,
  });

  @override
  State<BattleWidget> createState() => _BattleWidgetState();
}

class _BattleWidgetState extends State<BattleWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color(0xFFF59E0B).withOpacity(0.3),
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
      child: Column(
        children: [
          // Battle header
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Color(0xFFF59E0B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.emoji_events,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.battle['title'] ?? 'Quiz Battle',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Text(
                      widget.battle['subtitle'] ?? '1v1 Battle',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(widget.battle['status'] ?? 'waiting'),
            ],
          ),

          SizedBox(height: 16),

          // Players
          Row(
            children: [
              // Player 1
              Expanded(
                child: _buildPlayerInfo(
                  widget.battle['player1'] ?? {'name': 'You', 'avatar': '👤', 'score': 0},
                  true,
                ),
              ),

              // VS indicator
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'VS',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ),

              // Player 2
              Expanded(
                child: _buildPlayerInfo(
                  widget.battle['player2'] ?? {'name': 'Opponent', 'avatar': '🤖', 'score': 0},
                  false,
                ),
              ),
            ],
          ),

          SizedBox(height: 16),

          // Battle info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem(
                Icons.quiz,
                '${widget.battle['questions'] ?? 10} questions',
                Color(0xFF6366F1),
              ),
              _buildInfoItem(
                Icons.timer,
                '${widget.battle['time'] ?? 30}s each',
                Color(0xFFEF4444),
              ),
              _buildInfoItem(
                Icons.star,
                '${widget.battle['points'] ?? 100} points',
                Color(0xFFF59E0B),
              ),
            ],
          ),

          SizedBox(height: 16),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.battle['status'] == 'active' ? null : widget.onJoin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF59E0B),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    widget.battle['status'] == 'active' ? 'In Progress' : 'Join Battle',
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton(
                onPressed: widget.onWatch,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xFFF59E0B)),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Watch',
                  style: TextStyle(color: Color(0xFFF59E0B)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerInfo(Map<String, dynamic> player, bool isPlayer1) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isPlayer1 ? Color(0xFFF59E0B).withOpacity(0.1) : Color(0xFF6B7280).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isPlayer1 ? Color(0xFFF59E0B) : Color(0xFF6B7280),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isPlayer1 ? Color(0xFFF59E0B) : Color(0xFF6B7280),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                player['avatar'] ?? '👤',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            player['name'] ?? 'Player',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 4),
          Text(
            '${player['score'] ?? 0} pts',
            style: TextStyle(
              fontSize: 10,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    String text;

    switch (status.toLowerCase()) {
      case 'waiting':
        color = Color(0xFFF59E0B);
        text = 'Waiting';
        break;
      case 'active':
        color = Color(0xFF10B981);
        text = 'Live';
        break;
      case 'completed':
        color = Color(0xFF6B7280);
        text = 'Ended';
        break;
      default:
        color = Color(0xFF6B7280);
        text = status;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}
