import 'package:hive/hive.dart';

part 'chat_message_model.g.dart';

@HiveType(typeId: 5)
class AIMessageModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final AIBot bot;

  @HiveField(2)
  final String content;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final MessageSender sender;

  @HiveField(5)
  final bool isEdited;

  @HiveField(6)
  final List<String> attachments;

  const AIMessageModel({
    required this.id,
    required this.bot,
    required this.content,
    required this.createdAt,
    this.sender = MessageSender.user,
    this.isEdited = false,
    this.attachments = const [],
  });

  AIMessageModel copyWith({
    String? id,
    AIBot? bot,
    String? content,
    DateTime? createdAt,
    MessageSender? sender,
    bool? isEdited,
    List<String>? attachments,
  }) {
    return AIMessageModel(
      id: id ?? this.id,
      bot: bot ?? this.bot,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      sender: sender ?? this.sender,
      isEdited: isEdited ?? this.isEdited,
      attachments: attachments ?? this.attachments,
    );
  }
}

@HiveType(typeId: 6)
enum MessageSender {
  @HiveField(0)
  user,

  @HiveField(1)
  ai,
}

@HiveType(typeId: 7)
class AIBot extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String icon;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final String gradient;

  @HiveField(5)
  final bool isActive;

  const AIBot({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.gradient,
    this.isActive = true,
  });

  static const List<AIBot> defaultBots = [
    AIBot(
      id: 'chatgpt',
      name: 'ChatGPT',
      icon: '🤖',
      description: 'General knowledge & coding',
      gradient: 'from-green-500 to-emerald-600',
    ),
    AIBot(
      id: 'perplexity',
      name: 'Perplexity',
      icon: '🔍',
      description: 'Research & citations',
      gradient: 'from-blue-500 to-cyan-500',
    ),
    AIBot(
      id: 'grok',
      name: 'Grok',
      icon: '⚡',
      description: 'Real-time info',
      gradient: 'from-purple-500 to-pink-500',
    ),
    AIBot(
      id: 'gemini',
      name: 'Gemini',
      icon: '✨',
      description: 'Multimodal AI',
      gradient: 'from-orange-500 to-red-500',
    ),
    AIBot(
      id: 'claude',
      name: 'Claude',
      icon: '🧠',
      description: 'Analysis & reasoning',
      gradient: 'from-indigo-500 to-purple-600',
    ),
  ];
}
