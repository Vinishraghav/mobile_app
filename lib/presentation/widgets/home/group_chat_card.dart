import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'typing_indicator.dart';

/// GroupChatCard - WhatsApp-style group chat card widget
///
/// Features:
/// - Group avatar with colored circle and first letter
/// - Group name and last message preview
/// - Online indicator with pulsing animation
/// - Unread message badge
/// - Timestamp display
/// - Pin and attachment indicators
/// - Message read status (double ticks)
class GroupChatCard extends StatelessWidget {
  final String groupName;
  final String lastMessage;
  final String senderName;
  final String timestamp;
  final int unreadCount;
  final bool isOnline;
  final bool isPinned;
  final bool hasAttachment;
  final bool isRead;
  final bool isMuted;
  final bool isTyping;
  final String typingUserName;
  final Color avatarColor;
  final String groupEmoji;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const GroupChatCard({
    super.key,
    required this.groupName,
    required this.lastMessage,
    required this.senderName,
    required this.timestamp,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isPinned = false,
    this.hasAttachment = false,
    this.isRead = true,
    this.isMuted = false,
    this.isTyping = false,
    this.typingUserName = '',
    required this.avatarColor,
    this.groupEmoji = '',
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        decoration: BoxDecoration(
          color: isPinned ? const Color(0xFFF8F9FF) : Colors.white,
          border: isPinned ? Border.all(color: const Color(0xFF6366F1).withOpacity(0.2), width: 1) : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Group Avatar
            Stack(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: avatarColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isOnline ? const Color(0xFF10B981) : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      groupEmoji.isNotEmpty ? groupEmoji : groupName[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                // Online indicator
                if (isOnline)
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 12),

            // Content
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header row
                    Row(
                      children: [
                        // Group name and pin
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                groupName,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isMuted ? AppColors.textSecondary : AppColors.textPrimary,
                                ),
                              ),
                              if (isPinned) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.push_pin,
                                  size: 14,
                                  color: const Color(0xFF6366F1),
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Timestamp
                        Text(
                          timestamp,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Message preview row
                    Row(
                      children: [
                        // Sender and message or typing indicator
                        Expanded(
                          child: isTyping
                              ? TypingIndicator(
                                  userName: typingUserName,
                                  dotColor: const Color(0xFF10B981),
                                )
                              : RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isMuted ? AppColors.textSecondary : AppColors.textSecondary,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '$senderName: ',
                                        style: TextStyle(
                                          fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
                                          color: unreadCount > 0
                                              ? AppColors.textPrimary
                                              : (isMuted ? AppColors.textSecondary : AppColors.textSecondary),
                                        ),
                                      ),
                                      TextSpan(
                                        text: lastMessage,
                                        style: TextStyle(
                                          fontWeight: unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                        ),

                        const SizedBox(width: 8),

                        // Attachment and read status
                        Row(
                          children: [
                            // Attachment icon
                            if (hasAttachment)
                              Icon(
                                Icons.attach_file,
                                size: 14,
                                color: AppColors.textSecondary,
                              ),

                            // Read status
                            if (isRead)
                              Icon(
                                Icons.done_all,
                                size: 14,
                                color: unreadCount > 0 ? const Color(0xFF10B981) : AppColors.textSecondary,
                              )
                            else
                              Icon(
                                Icons.done,
                                size: 14,
                                color: AppColors.textSecondary,
                              ),

                            // Unread badge
                            if (unreadCount > 0)
                              Container(
                                margin: const EdgeInsets.only(left: 6),
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF10B981),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  unreadCount > 99 ? '99+' : unreadCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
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
          ],
        ),
      ),
    );
  }
}
