import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/base/base_screen.dart';
import '../../../core/theme/study_hub_theme.dart';
import '../../../data/models/ai_chat_model.dart';

class AIChatScreen extends BaseStatefulScreen {
  final String? initialBotId;

  const AIChatScreen({super.key, this.initialBotId});

  @override
  String get screenName => 'ai_chat';

  @override
  BaseStatefulScreenState createState() => _AIChatScreenState();
}

class _AIChatScreenState extends BaseStatefulScreenState<AIChatScreen> {
  AIBot? selectedBot;
  final List<AIMessageModel> messages = [];

  @override
  void initState() {
    super.initState();
    selectedBot = widget.initialBotId != null
        ? AIBot.defaultBots.firstWhere(
            (bot) => bot.id == widget.initialBotId,
            orElse: () => AIBot.defaultBots.first,
          )
        : AIBot.defaultBots.first;
  }

  @override
  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        // Header with bot selector
        _ChatHeader(
          selectedBot: selectedBot,
          onBotSelected: (bot) {
            setState(() {
              selectedBot = bot;
              messages.clear();
            });
          },
          onClearChat: () {
            setState(() {
              messages.clear();
            });
          },
        ),

        // Swipe hint
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          color: StudyHubColors.infoColor.withOpacity(0.1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.swipe,
                size: 16,
                color: StudyHubColors.infoColor,
              ),
              const SizedBox(width: 8),
              Text(
                'Swipe left/right to switch between AI bots',
                style: StudyHubTextStyles.body3.copyWith(
                  color: StudyHubColors.infoColor,
                ),
              ),
            ],
          ),
        ),

        // Messages area
        Expanded(
          child: messages.isEmpty
              ? _EmptyChatState(bot: selectedBot)
              : _MessagesList(
                  messages: messages,
                  selectedBot: selectedBot,
                  isTyping: false,
                  scrollController: ScrollController(),
                  onBotSwipe: (direction) {
                    final currentIndex = AIBot.defaultBots.indexWhere(
                      (bot) => bot.id == selectedBot?.id,
                    );
                    final newIndex = direction == 'left'
                        ? (currentIndex > 0 ? currentIndex - 1 : AIBot.defaultBots.length - 1)
                        : (currentIndex < AIBot.defaultBots.length - 1 ? currentIndex + 1 : 0);

                    setState(() {
                      selectedBot = AIBot.defaultBots[newIndex];
                      messages.clear();
                    });
                  },
                ),
        ),

        // Message input (placeholder)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: StudyHubColors.surfaceColor,
            border: Border(
              top: BorderSide(color: StudyHubColors.gray200),
            ),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.attach_file,
                  color: StudyHubColors.textSecondary,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: StudyHubColors.gray100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: StudyHubColors.gray100,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Ask ${selectedBot?.name ?? 'AI'} anything...',
                      hintStyle: StudyHubTextStyles.body2.copyWith(
                        color: StudyHubColors.textTertiary,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        _addMessage(value.trim());
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  gradient: StudyHubGradients.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.send,
                    color: StudyHubColors.textInverse,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _addMessage(String content) {
    setState(() {
      // Add user message
      messages.add(AIMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        bot: selectedBot!,
        content: content,
        createdAt: DateTime.now(),
        sender: MessageSender.user,
      ));

      // Simulate AI response
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            messages.add(AIMessageModel(
              id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
              bot: selectedBot!,
              content: 'This is a demo response from ${selectedBot!.name}. In a real app, this would connect to the actual AI API.',
              createdAt: DateTime.now(),
              sender: MessageSender.ai,
            ));
          });
        }
      });
    });
  }
}

class _ChatHeader extends StatelessWidget {
  final AIBot? selectedBot;
  final Function(AIBot) onBotSelected;
  final VoidCallback onClearChat;

  const _ChatHeader({
    required this.selectedBot,
    required this.onBotSelected,
    required this.onClearChat,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: selectedBot != null
            ? StudyHubGradients.aiGradient
            : StudyHubGradients.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 20),
      child: Column(
        children: [
          // Top row with back button and clear chat
          Row(
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(
                  Icons.arrow_back,
                  color: StudyHubColors.textInverse,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: StudyHubColors.surfaceColor.withOpacity(0.2),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onClearChat,
                icon: const Icon(
                  Icons.delete_outline,
                  color: StudyHubColors.textInverse,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: StudyHubColors.surfaceColor.withOpacity(0.2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Bot info
          if (selectedBot != null) ...[
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: StudyHubColors.surfaceColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  selectedBot!.icon,
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              selectedBot!.name,
              style: StudyHubTextStyles.headline6.copyWith(
                color: StudyHubColors.textInverse,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              selectedBot!.description,
              style: StudyHubTextStyles.body2.copyWith(
                color: StudyHubColors.textInverse.withOpacity(0.8),
              ),
            ),
          ],

          const SizedBox(height: 16),

          // Bot selector tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: AIBot.defaultBots.map((bot) {
                final isSelected = selectedBot?.id == bot.id;
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: ElevatedButton(
                    onPressed: () => onBotSelected(bot),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected
                          ? StudyHubColors.surfaceColor
                          : StudyHubColors.surfaceColor.withOpacity(0.2),
                      foregroundColor: isSelected
                          ? StudyHubColors.textPrimary
                          : StudyHubColors.textInverse,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: Row(
                      children: [
                        Text(bot.icon, style: const TextStyle(fontSize: 16)),
                        const SizedBox(width: 8),
                        Text(
                          bot.name,
                          style: StudyHubTextStyles.body2.copyWith(
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessagesList extends StatelessWidget {
  final List<AIMessageModel> messages;
  final AIBot? selectedBot;
  final bool isTyping;
  final ScrollController scrollController;
  final Function(String) onBotSwipe;

  const _MessagesList({
    required this.messages,
    required this.selectedBot,
    required this.isTyping,
    required this.scrollController,
    required this.onBotSwipe,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.velocity.pixelsPerSecond.dx.abs() > 500) {
          final direction = details.velocity.pixelsPerSecond.dx > 0 ? 'right' : 'left';
          onBotSwipe(direction);
        }
      },
      child: Container(
        color: StudyHubColors.gray100,
        child: ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length + (isTyping ? 1 : 0) + (messages.isEmpty ? 1 : 0),
          itemBuilder: (context, index) {
            if (messages.isEmpty && index == 0) {
              return _EmptyChatState(bot: selectedBot);
            }

            if (index == messages.length && isTyping) {
              return _TypingIndicator(bot: selectedBot);
            }

            if (index < messages.length) {
              return _ChatMessageBubble(message: messages[index]);
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}

class _ChatMessageBubble extends StatelessWidget {
  final AIMessageModel message;

  const _ChatMessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == MessageSender.user;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: StudyHubGradients.aiGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  message.bot.icon,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],

          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? StudyHubColors.primaryColor : StudyHubColors.surfaceColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: StudyHubShadows.small,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isUser) ...[
                    Text(
                      message.bot.name,
                      style: StudyHubTextStyles.caption.copyWith(
                        color: StudyHubColors.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    message.content,
                    style: StudyHubTextStyles.body1.copyWith(
                      color: isUser ? StudyHubColors.textInverse : StudyHubColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatTime(message.createdAt),
                    style: StudyHubTextStyles.caption.copyWith(
                      color: isUser
                          ? StudyHubColors.textInverse.withOpacity(0.7)
                          : StudyHubColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (isUser) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                color: StudyHubColors.gray200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.person,
                size: 16,
                color: StudyHubColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class _TypingIndicator extends StatelessWidget {
  final AIBot? bot;

  const _TypingIndicator({required this.bot});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (bot != null) ...[
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: StudyHubGradients.aiGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  bot!.icon,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: StudyHubColors.surfaceColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: StudyHubShadows.small,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Typing',
                  style: StudyHubTextStyles.body2.copyWith(
                    color: StudyHubColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      StudyHubColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyChatState extends StatelessWidget {
  final AIBot? bot;

  const _EmptyChatState({required this.bot});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (bot != null) ...[
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: StudyHubGradients.aiGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  bot!.icon,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
          Text(
            'Chat with ${bot?.name ?? 'AI'}',
            style: StudyHubTextStyles.headline5.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            bot?.description ?? 'Ask me anything!',
            style: StudyHubTextStyles.body1.copyWith(
              color: StudyHubColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _MessageInput extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onSend;
  final AIBot? selectedBot;

  const _MessageInput({
    required this.controller,
    required this.onSend,
    required this.selectedBot,
  });

  @override
  State<_MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<_MessageInput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: StudyHubColors.surfaceColor,
        border: Border(
          top: BorderSide(color: StudyHubColors.gray200),
        ),
      ),
      child: Column(
        children: [
          // Quick action buttons
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _QuickActionChip(
                  label: 'Explain concept',
                  color: const Color(0xFF8B5CF6),
                  onTap: () => _insertQuickAction('Explain this concept: '),
                ),
                const SizedBox(width: 8),
                _QuickActionChip(
                  label: 'Code example',
                  color: const Color(0xFF3B82F6),
                  onTap: () => _insertQuickAction('Show me a code example for: '),
                ),
                const SizedBox(width: 8),
                _QuickActionChip(
                  label: 'Summarize',
                  color: const Color(0xFF10B981),
                  onTap: () => _insertQuickAction('Summarize: '),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Input field
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.attach_file,
                  color: StudyHubColors.textSecondary,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: StudyHubColors.gray100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: StudyHubColors.gray100,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    controller: widget.controller,
                    decoration: InputDecoration(
                      hintText: 'Ask ${widget.selectedBot?.name ?? 'AI'} anything...',
                      hintStyle: StudyHubTextStyles.body2.copyWith(
                        color: StudyHubColors.textTertiary,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    maxLines: null,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        widget.onSend(value.trim());
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  gradient: StudyHubGradients.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: IconButton(
                  onPressed: widget.controller.text.trim().isNotEmpty
                      ? () => widget.onSend(widget.controller.text.trim())
                      : null,
                  icon: const Icon(
                    Icons.send,
                    color: StudyHubColors.textInverse,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _insertQuickAction(String text) {
    final currentText = widget.controller.text;
    final newText = currentText.isEmpty ? text : '$currentText $text';
    widget.controller.text = newText;
    widget.controller.selection = TextSelection.fromPosition(
      TextPosition(offset: newText.length),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionChip({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: StudyHubTextStyles.body3.copyWith(
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
