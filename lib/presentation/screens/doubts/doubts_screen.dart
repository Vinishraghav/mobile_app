import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/index.dart';
import 'ai_chat_detail_screen.dart';

/// DoubtsScreen - AI Assistants listing
/// 
/// Features:
/// - 5 AI bot cards with avatars
/// - Unread count badges
/// - Last message preview
/// - Tap to open chat
class DoubtsScreen extends StatefulWidget {
  const DoubtsScreen({super.key});

  @override
  State<DoubtsScreen> createState() => _DoubtsScreenState();
}

class _DoubtsScreenState extends State<DoubtsScreen> {
  // AI data map for navigation
  static const Map<String, Map<String, dynamic>> aiData = {
    'chatgpt': {
      'name': 'ChatGPT',
      'description': 'General knowledge & coding',
      'avatar': '🤖',
      'gradient': LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)]),
    },
    'perplexity': {
      'name': 'Perplexity',
      'description': 'Research & fact-checking',
      'avatar': '🔍',
      'gradient': LinearGradient(colors: [Color(0xFF9D8CFF), Color(0xFFEC4899)]),
    },
    'grok': {
      'name': 'Grok',
      'description': 'Quick answers & humor',
      'avatar': '⚡',
      'gradient': LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFEAB308)]),
    },
    'gemini': {
      'name': 'Gemini',
      'description': 'Google\'s AI assistant',
      'avatar': '✨',
      'gradient': LinearGradient(colors: [Color(0xFF5B6EFF), Color(0xFF9D8CFF)]),
    },
    'claude': {
      'name': 'Claude',
      'description': 'Detailed explanations',
      'avatar': '🎯',
      'gradient': LinearGradient(colors: [Color(0xFF14B8A6), Color(0xFF0891B2)]),
    },
  };

  void _handleAITap(String aiType) {
    final data = aiData[aiType]!;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AIChatDetailScreen(
          aiType: aiType,
          aiName: data['name'] as String,
          aiDescription: data['description'] as String,
          aiGradient: data['gradient'] as LinearGradient,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final aiAssistants = [
      {
        'aiType': 'chatgpt',
        'name': 'ChatGPT',
        'avatar': '🤖',
        'gradient': const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF059669)],
        ),
        'description': 'General knowledge & coding',
        'lastMessage': 'Asked about React hooks',
        'unreadCount': 2,
      },
      {
        'aiType': 'perplexity',
        'name': 'Perplexity',
        'avatar': '🔍',
        'gradient': const LinearGradient(
          colors: [Color(0xFF9D8CFF), Color(0xFFEC4899)],
        ),
        'description': 'Research & fact-checking',
        'lastMessage': 'Searched quantum physics',
        'unreadCount': 0,
      },
      {
        'aiType': 'grok',
        'name': 'Grok',
        'avatar': '⚡',
        'gradient': const LinearGradient(
          colors: [Color(0xFFF59E0B), Color(0xFFEAB308)],
        ),
        'description': 'Quick answers & humor',
        'lastMessage': 'No recent conversation',
        'unreadCount': 1,
      },
      {
        'aiType': 'gemini',
        'name': 'Gemini',
        'avatar': '✨',
        'gradient': const LinearGradient(
          colors: [Color(0xFF5B6EFF), Color(0xFF9D8CFF)],
        ),
        'description': "Google's AI assistant",
        'lastMessage': 'Asked about Flutter',
        'unreadCount': 2,
      },
      {
        'aiType': 'claude',
        'name': 'Claude',
        'avatar': '🎯',
        'gradient': const LinearGradient(
          colors: [Color(0xFF14B8A6), Color(0xFF0891B2)],
        ),
        'description': 'Detailed explanations',
        'lastMessage': 'Discussed algorithms',
        'unreadCount': 0,
      },
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'AI Assistants',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.help_outline, color: Colors.white),
                      onPressed: () {
                        CustomToast.show(
                          context,
                          'Choose an AI to get instant help!',
                          ToastType.info,
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              // Main Content
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: aiAssistants.length,
                    itemBuilder: (context, index) {
                      final assistant = aiAssistants[index];
                      return _AIAssistantCard(
                        assistant: assistant,
                      ).animate().fadeIn(delay: (index * 80).ms).slideX();
                    },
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

class _AIAssistantCard extends StatelessWidget {
  final Map<String, dynamic> assistant;

  const _AIAssistantCard({required this.assistant});

  @override
  Widget build(BuildContext context) {
    final int unreadCount = assistant['unreadCount'] as int;
    final state = context.findAncestorStateOfType<_DoubtsScreenState>();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: StudyHubCard(
        onTap: () {
          if (state != null) {
            state._handleAITap(assistant['aiType'] as String);
          }
        },
        child: Row(
          children: [
            // Avatar
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: assistant['gradient'] as LinearGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  assistant['avatar'],
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    assistant['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    assistant['description'],
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    assistant['lastMessage'],
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            
            const SizedBox(width: 8),
            
            // Right Side
            Column(
              children: [
                // Unread Badge
                if (unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    constraints: const BoxConstraints(
                      minWidth: 22,
                      minHeight: 22,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        unreadCount > 99 ? '99+' : '$unreadCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                
                const SizedBox(height: 8),
                
                // Chevron
                Icon(
                  Icons.chevron_right,
                  color: AppColors.gray400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
