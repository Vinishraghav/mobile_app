import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// MessageBubble - WhatsApp-style message bubble widget
///
/// Features:
/// - Proper left/right alignment based on sender
/// - Rounded corners like WhatsApp (left: top-left and bottom-left rounded, right: top-right and bottom-right rounded)
/// - Sender name for received messages
/// - Timestamp positioning
/// - Proper spacing and colors
class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isMe) ...[
            // Avatar for received messages
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF25D366).withOpacity(0.1),
              child: Text(
                message.sender[0].toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25D366),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Message content
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: message.isMe
                    ? const Color(0xFF25D366) // WhatsApp green for sent messages
                    : const Color(0xFFE5E5EA), // WhatsApp grey for received messages
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: message.isMe ? const Radius.circular(18) : const Radius.circular(4),
                  bottomRight: message.isMe ? const Radius.circular(4) : const Radius.circular(18),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sender name (only for received messages)
                  if (!message.isMe)
                    Text(
                      message.sender,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF25D366),
                      ),
                    ),

                  if (!message.isMe)
                    const SizedBox(height: 2),

                  // Message text
                  Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 14,
                      color: message.isMe ? Colors.white : const Color(0xFF1F2937),
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Timestamp
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        message.time,
                        style: TextStyle(
                          fontSize: 11,
                          color: message.isMe
                              ? Colors.white.withOpacity(0.7)
                              : const Color(0xFF8E8E93),
                        ),
                      ),
                      if (message.isMe) ...[
                        const SizedBox(width: 4),
                        // Read receipt icons (WhatsApp style)
                        const Icon(
                          Icons.done_all,
                          size: 12,
                          color: Colors.white,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (message.isMe)
            const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// Message model for chat messages
class Message {
  final String id;
  final String text;
  final String sender;
  final bool isMe;
  final String time;

  const Message({
    required this.id,
    required this.text,
    required this.sender,
    required this.isMe,
    required this.time,
  });
}

/// TypingIndicator - WhatsApp-style typing animation
class TypingIndicator extends StatelessWidget {
  final String sender;

  const TypingIndicator({
    super.key,
    required this.sender,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: const Color(0xFF25D366).withOpacity(0.1),
            child: Text(
              sender[0].toUpperCase(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25D366),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE5E5EA),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Text(
                  '$sender is typing',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8E8E93),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 20,
                  height: 12,
                  child: Row(
                    children: List.generate(3, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 2),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeInOut,
                          width: 3,
                          height: 3 + (index * 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8E8E93),
                            borderRadius: BorderRadius.circular(1.5),
                          ),
                        ).animate(
                          onPlay: (controller) => controller.repeat(reverse: true),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: -0.1);
  }
}
