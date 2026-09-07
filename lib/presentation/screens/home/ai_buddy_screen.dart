import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// AIBuddyScreen - AI Study Buddy with chat interface
///
/// Features:
/// - Text input for questions
/// - Gemini API integration (demo mode)
/// - Quick suggestion buttons
/// - Chat history
/// - Voice input option
/// - Copy/Share answers
/// - Bookmark responses
class AIBuddyScreen extends StatefulWidget {
  const AIBuddyScreen({super.key});

  @override
  State<AIBuddyScreen> createState() => _AIBuddyScreenState();
}

class _AIBuddyScreenState extends State<AIBuddyScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _chatHistory = [];
  bool _isTyping = false;

  final List<String> _quickSuggestions = [
    'Explain this concept',
    'Solve this problem',
    'Study tips',
    'Make flashcards',
    'Quiz me on this',
    'Summarize topic'
  ];

  @override
  void initState() {
    super.initState();
    _initializeChat();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _initializeChat() {
    // Add welcome message
    _chatHistory.add({
      'id': 'welcome',
      'type': 'ai',
      'message': 'Hi! I\'m your AI Study Buddy! 🤖\n\nI can help you with:\n• Explaining concepts\n• Solving problems\n• Creating study materials\n• Quiz questions\n• Study tips\n\nWhat would you like to learn today?',
      'timestamp': DateTime.now().subtract(Duration(minutes: 1)),
      'isBookmarked': false,
    });
  }

  void _sendMessage(String message) {
    if (message.trim().isEmpty) return;

    // Add user message
    setState(() {
      _chatHistory.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'type': 'user',
        'message': message,
        'timestamp': DateTime.now(),
      });
    });

    _messageController.clear();
    _showTypingIndicator();

    // Simulate AI response (replace with actual Gemini API call)
    Future.delayed(Duration(seconds: 2), () {
      _generateAIResponse(message);
    });
  }

  void _showTypingIndicator() {
    setState(() {
      _isTyping = true;
    });
  }

  void _hideTypingIndicator() {
    setState(() {
      _isTyping = false;
    });
  }

  void _generateAIResponse(String userMessage) {
    _hideTypingIndicator();

    String response;
    bool isBookmarked = false;

    // Generate contextual response based on user message
    if (userMessage.toLowerCase().contains('explain')) {
      response = 'I\'d be happy to explain that concept! Let me break it down for you step by step:\n\n1. **First, let\'s understand the basics**\n   - This is the foundation you need to know\n\n2. **Key principles**\n   - Here are the main ideas\n\n3. **Examples**\n   - Let me show you how this works in practice\n\n4. **Common mistakes to avoid**\n   - These are important pitfalls\n\nWould you like me to elaborate on any of these points or provide practice questions?';
    } else if (userMessage.toLowerCase().contains('solve') || userMessage.toLowerCase().contains('problem')) {
      response = 'Let\'s solve this problem together! Here\'s my step-by-step solution:\n\n**Given:** The problem details\n**Find:** What we need to determine\n\n**Solution:**\n1. Step 1: Start with the basic equation\n2. Step 2: Apply the relevant formula\n3. Step 3: Substitute the given values\n4. Step 4: Calculate the result\n\n**Answer:** The final solution\n\n**Explanation:** Why this approach works\n\nWould you like me to explain any step in more detail or show similar problems?';
    } else if (userMessage.toLowerCase().contains('tips') || userMessage.toLowerCase().contains('study')) {
      response = 'Here are some effective study tips for this topic:\n\n📚 **Active Learning Techniques**\n• Practice with examples\n• Teach the concept to someone else\n• Create mind maps or diagrams\n\n⏰ **Time Management**\n• Use Pomodoro technique (25 min study + 5 min break)\n• Study during your peak energy hours\n• Take regular breaks to maintain focus\n\n🧠 **Memory Strategies**\n• Use spaced repetition\n• Connect new info to what you already know\n• Use mnemonics for complex concepts\n\n🎯 **Practice Methods**\n• Do practice problems daily\n• Test yourself regularly\n• Review mistakes and understand why\n\nWhich of these would you like me to help you implement?';
    } else if (userMessage.toLowerCase().contains('flashcard')) {
      response = 'I\'ll help you create flashcards for this topic! Here are some key cards:\n\n🔵 **Card 1 (Front):** What is [concept]?\n**Card 1 (Back):** [Definition and key points]\n\n🟡 **Card 2 (Front):** How does [concept] work?\n**Card 2 (Back):** [Step-by-step explanation]\n\n🟢 **Card 3 (Front):** Example of [concept]\n**Card 3 (Back):** [Practical example with solution]\n\nWould you like me to create more cards or help you with the answers?';
    } else if (userMessage.toLowerCase().contains('quiz')) {
      response = 'Let\'s test your knowledge with a quick quiz!\n\n**Question 1:** [Question here]\nA) Option A\nB) Option B\nC) Option C\nD) Option D\n\n**Question 2:** [Question here]\nA) Option A\nB) Option B\nC) Option C\nD) Option D\n\n**Question 3:** [Question here]\nA) Option A\nB) Option B\nC) Option C\nD) Option D\n\nReply with your answers (e.g., "1:A, 2:B, 3:C") and I\'ll check them!';
    } else {
      response = 'That\'s an interesting question! Let me help you with that.\n\nBased on your question about "$userMessage", here\'s what I understand and can help with:\n\n💡 **My understanding:** You want to learn about this topic\n\n📖 **Key information:**\n• Main concept or definition\n• Important principles\n• Practical applications\n\n🔍 **Next steps:**\n• Would you like me to explain the basics?\n• Should I provide examples?\n• Do you want practice questions?\n\nWhat specific aspect would you like me to focus on?';
    }

    setState(() {
      _chatHistory.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'type': 'ai',
        'message': response,
        'timestamp': DateTime.now(),
        'isBookmarked': isBookmarked,
      });
    });
  }

  void _toggleBookmark(String messageId) {
    setState(() {
      final messageIndex = _chatHistory.indexWhere((msg) => msg['id'] == messageId);
      if (messageIndex != -1) {
        _chatHistory[messageIndex]['isBookmarked'] = !_chatHistory[messageIndex]['isBookmarked'];
      }
    });
  }

  void _copyMessage(String message) {
    // Copy to clipboard (implement actual clipboard functionality)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Message copied to clipboard!')),
    );
  }

  void _shareMessage(String message) {
    // Share functionality (implement actual sharing)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Share feature coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Color(0xFF3B82F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.smart_toy, color: Colors.white, size: 20),
            ),
            SizedBox(width: 12),
            Text('AI Study Buddy'),
          ],
        ),
        backgroundColor: Color(0xFF3B82F6),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Chat history feature coming soon!')),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('AI settings coming soon!')),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3B82F6),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: Column(
          children: [
            // Chat Messages
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: _chatHistory.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _chatHistory.length && _isTyping) {
                    return _buildTypingIndicator();
                  }
                  return _buildMessageBubble(_chatHistory[index]);
                },
              ),
            ),

            // Quick Suggestions
            if (_chatHistory.length <= 2)
              Container(
                padding: EdgeInsets.all(16),
                color: Color(0xFFF8F9FE),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Suggestions:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _quickSuggestions.map((suggestion) {
                        return _buildSuggestionChip(suggestion);
                      }).toList(),
                    ),
                  ],
                ),
              ),

            // Message Input
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isUser = message['type'] == 'user';

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Color(0xFF3B82F6),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                Icons.smart_toy,
                color: Colors.white,
                size: 20,
              ),
            ),
            SizedBox(width: 12),
          ],

          Flexible(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? Color(0xFF3B82F6) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message['message'],
                    style: TextStyle(
                      fontSize: 14,
                      color: isUser ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatTime(message['timestamp']),
                        style: TextStyle(
                          fontSize: 12,
                          color: isUser
                              ? Colors.white.withOpacity(0.7)
                              : AppColors.textSecondary,
                        ),
                      ),
                      if (!isUser)
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'bookmark') {
                              _toggleBookmark(message['id']);
                            } else if (value == 'copy') {
                              _copyMessage(message['message']);
                            } else if (value == 'share') {
                              _shareMessage(message['message']);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'bookmark',
                              child: Row(
                                children: [
                                  Icon(
                                    message['isBookmarked'] == true
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(message['isBookmarked'] == true
                                      ? 'Bookmarked'
                                      : 'Bookmark'),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'copy',
                              child: Row(
                                children: [
                                  Icon(Icons.copy, size: 18),
                                  SizedBox(width: 8),
                                  Text('Copy'),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'share',
                              child: Row(
                                children: [
                                  Icon(Icons.share, size: 18),
                                  SizedBox(width: 8),
                                  Text('Share'),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (isUser) ...[
            SizedBox(width: 12),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Color(0xFF10B981),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Icons.smart_toy,
              color: Colors.white,
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  'AI is typing',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(width: 8),
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF3B82F6)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String suggestion) {
    return GestureDetector(
      onTap: () => _sendMessage(suggestion),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Color(0xFF3B82F6).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Text(
          suggestion,
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF3B82F6),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(16),
      color: Color(0xFFF8F9FE),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.gray200,
                  width: 1,
                ),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Ask me anything...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
                textInputAction: TextInputAction.send,
                onSubmitted: (message) => _sendMessage(message),
              ),
            ),
          ),
          SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: () => _sendMessage(_messageController.text),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
}
