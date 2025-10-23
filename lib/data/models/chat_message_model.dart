import 'package:hive/hive.dart';

part 'chat_message_model.g.dart';

@HiveType(typeId: 2)
class ChatMessage extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String chatId; // AI identifier (chatgpt, perplexity, etc.)

  @HiveField(2)
  final String message;

  @HiveField(3)
  final bool isUser;

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  final bool hasCodeBlock;

  @HiveField(6)
  final String? codeLanguage;

  ChatMessage({
    required this.id,
    required this.chatId,
    required this.message,
    required this.isUser,
    required this.timestamp,
    this.hasCodeBlock = false,
    this.codeLanguage,
  });

  String get timeString {
    final hour = timestamp.hour;
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }
}
