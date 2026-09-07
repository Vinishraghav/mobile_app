import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/chat_service.dart';

// Chat Service Provider
final chatServiceProvider = Provider<ChatService>((ref) => ChatService());

// Stream messages for a specific group
final messagesStreamProvider = StreamProvider.family<List<Map<String, dynamic>>, String>((ref, groupId) {
  final chatService = ref.watch(chatServiceProvider);
  return chatService.streamMessages(groupId);
});

// Get messages (one-time)
final messagesProvider = FutureProvider.family<List<Map<String, dynamic>>, String>((ref, groupId) async {
  final chatService = ref.watch(chatServiceProvider);
  return await chatService.getMessages(groupId);
});
