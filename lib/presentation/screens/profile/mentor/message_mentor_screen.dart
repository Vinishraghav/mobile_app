import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/mentor_model.dart';
import '../../../../data/models/message_model.dart';
import '../../../widgets/common/custom_toast.dart';

/// MessageMentorScreen - 1-on-1 chat with mentor
class MessageMentorScreen extends StatefulWidget {
  final Mentor mentor;

  const MessageMentorScreen({super.key, required this.mentor});

  @override
  State<MessageMentorScreen> createState() => _MessageMentorScreenState();
}

class _MessageMentorScreenState extends State<MessageMentorScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Message> _messages;
  final bool _isOnline = true;

  @override
  void initState() {
    super.initState();
    _messages = _getSampleMessages();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<Message> _getSampleMessages() {
    final now = DateTime.now();
    return [
      Message(
        id: '1',
        senderId: widget.mentor.id,
        senderName: widget.mentor.name,
        senderAvatar: null,
        text: 'Hi! Thanks for reaching out. How can I help you today?',
        timestamp: now.subtract(const Duration(hours: 2)),
        isCurrentUser: false,
      ),
      Message(
        id: '2',
        senderId: 'current_user',
        senderName: 'You',
        senderAvatar: null,
        text:
            'Hello! I\'m interested in learning more about system design interviews',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 58)),
        isCurrentUser: true,
      ),
      Message(
        id: '3',
        senderId: widget.mentor.id,
        senderName: widget.mentor.name,
        senderAvatar: null,
        text:
            'Great! System design is a crucial skill. What\'s your current experience level?',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 55)),
        isCurrentUser: false,
      ),
      Message(
        id: '4',
        senderId: 'current_user',
        senderName: 'You',
        senderAvatar: null,
        text:
            'I have about 2 years of experience in web development but haven\'t done many system design interviews',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 50)),
        isCurrentUser: true,
      ),
      Message(
        id: '5',
        senderId: widget.mentor.id,
        senderName: widget.mentor.name,
        senderAvatar: null,
        text:
            'Perfect! I can help you with that. I\'d recommend starting with understanding scalability concepts, then moving to specific architectures.',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 45)),
        isCurrentUser: false,
      ),
      Message(
        id: '6',
        senderId: widget.mentor.id,
        senderName: widget.mentor.name,
        senderAvatar: null,
        text:
            'Would you like to schedule a session where we can go through some real interview questions together?',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 44)),
        isCurrentUser: false,
      ),
      Message(
        id: '7',
        senderId: 'current_user',
        senderName: 'You',
        senderAvatar: null,
        text: 'Yes, that would be great! When are you available?',
        timestamp: now.subtract(const Duration(minutes: 30)),
        isCurrentUser: true,
      ),
      Message(
        id: '8',
        senderId: widget.mentor.id,
        senderName: widget.mentor.name,
        senderAvatar: null,
        text:
            'I have slots available this week. Click the "Schedule Session" button below to see my availability!',
        timestamp: now.subtract(const Duration(minutes: 28)),
        isCurrentUser: false,
      ),
    ].reversed.toList();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final newMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'current_user',
      senderName: 'You',
      senderAvatar: null,
      text: _messageController.text.trim(),
      timestamp: DateTime.now(),
      isCurrentUser: true,
    );

    setState(() {
      _messages.insert(0, newMessage);
    });

    _messageController.clear();

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white,
                  child: Text(
                    widget.mentor.initials,
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.mentor.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _isOnline ? 'Online' : 'Last seen 5 min ago',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {
              CustomToast.show(
                context,
                'Video call coming soon!',
                ToastType.info,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.phone),
            onPressed: () {
              CustomToast.show(
                context,
                'Voice call coming soon!',
                ToastType.info,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              reverse: true,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
          _buildScheduleSessionButton(),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    if (message.isCurrentUser) {
      return _buildCurrentUserMessage(message);
    } else {
      return _buildMentorMessage(message);
    }
  }

  Widget _buildMentorMessage(Message message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primaryBlue,
            child: Text(
              widget.mentor.initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.gray100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message.formattedTime,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 50),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms).slideX(begin: -0.1, end: 0);
  }

  Widget _buildCurrentUserMessage(Message message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const SizedBox(width: 50),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    message.text,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.formattedTime,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.done_all,
                        size: 14,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildScheduleSessionButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.gray50,
      child: OutlinedButton(
        onPressed: () {
          CustomToast.show(
            context,
            'Redirecting to booking page...',
            ToastType.info,
          );
        },
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.primaryBlue, width: 2),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_today, color: AppColors.primaryBlue, size: 18),
            const SizedBox(width: 8),
            Text(
              'Schedule Session',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: AppColors.gray300, width: 1),
        ),
      ),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.attach_file, color: AppColors.gray500),
            onPressed: () {
              CustomToast.show(
                context,
                'File attachment coming soon!',
                ToastType.info,
              );
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                hintStyle: TextStyle(color: AppColors.gray400),
                filled: true,
                fillColor: AppColors.gray50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}
