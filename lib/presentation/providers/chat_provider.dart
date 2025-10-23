import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/chat_message_model.dart';
import '../../core/services/ai_service.dart';

class ChatState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final bool isTyping;

  ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.isTyping = false,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    bool? isTyping,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      isTyping: isTyping ?? this.isTyping,
    );
  }
}

class ChatNotifier extends StateNotifier<ChatState> {
  final String aiType;
  late Box<ChatMessage> chatBox;
  final AIService _aiService = AIService();

  ChatNotifier(this.aiType) : super(ChatState()) {
    _init();
  }

  Future<void> _init() async {
    chatBox = await Hive.openBox<ChatMessage>('chats');
    _loadMessages();
  }

  void _loadMessages() {
    final allMessages = chatBox.values
        .where((msg) => msg.chatId == aiType)
        .toList();
    allMessages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    state = state.copyWith(messages: allMessages);
  }

  Future<void> sendMessage(String text) async {
    // Add user message
    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      chatId: aiType,
      message: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    await chatBox.put(userMsg.id, userMsg);
    _loadMessages();

    // Show typing indicator
    state = state.copyWith(isTyping: true);

    try {
      // Get conversation history (last 10 messages)
      final history = state.messages
          .take(10)
          .map((msg) => {
                'role': msg.isUser ? 'user' : 'assistant',
                'content': msg.message,
              })
          .toList()
          .reversed
          .toList();

      // Call real AI API
      final aiResponse = await _aiService.sendMessage(
        aiType: aiType,
        message: text,
        history: history,
      );

      // Add AI response
      final aiMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        chatId: aiType,
        message: aiResponse,
        isUser: false,
        timestamp: DateTime.now(),
        hasCodeBlock: aiResponse.contains('```'),
      );
      await chatBox.put(aiMsg.id, aiMsg);
    } catch (e) {
      // Error handling
      final errorMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        chatId: aiType,
        message: 'Sorry, I encountered an error: ${e.toString()}',
        isUser: false,
        timestamp: DateTime.now(),
      );
      await chatBox.put(errorMsg.id, errorMsg);
    }

    state = state.copyWith(isTyping: false);
    _loadMessages();
  }

  Future<void> clearHistory() async {
    final messagesToDelete = chatBox.values
        .where((msg) => msg.chatId == aiType)
        .map((msg) => msg.id)
        .toList();

    for (var id in messagesToDelete) {
      await chatBox.delete(id);
    }

    state = state.copyWith(messages: []);
  }
}

final chatProvider = StateNotifierProvider.family<ChatNotifier, ChatState, String>(
  (ref, aiType) => ChatNotifier(aiType),
);
