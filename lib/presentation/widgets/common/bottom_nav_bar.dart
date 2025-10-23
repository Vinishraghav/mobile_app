import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// BottomNavBar - 5-tab bottom navigation
/// 
/// Features:
/// - 5 tabs: Home, Groups, Doubts, Challenges, Profile
/// - Active tab with gradient circle background
/// - Badge support for unread notifications
/// - Tap animations
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabTapped;
  final int unreadDoubtsCount;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabTapped,
    this.unreadDoubtsCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavBarItem(
              icon: Icons.home,
              label: 'Home',
              index: 0,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.people,
              label: 'Groups',
              index: 1,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.message,
              label: 'Doubts',
              index: 2,
              currentIndex: currentIndex,
              onTap: onTabTapped,
              badgeCount: unreadDoubtsCount,
            ),
            _NavBarItem(
              icon: Icons.emoji_events,
              label: 'Challenges',
              index: 3,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.person,
              label: 'Profile',
              index: 4,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final Function(int) onTap;
  final int badgeCount;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  bool _isPressed = false;

  bool get isActive => widget.index == widget.currentIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap(widget.index);
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon with optional badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Icon container
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: isActive ? 40 : 32,
                    height: isActive ? 40 : 32,
                    decoration: isActive
                        ? const BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            shape: BoxShape.circle,
                          )
                        : null,
                    child: Icon(
                      widget.icon,
                      size: isActive ? 24 : 20,
                      color: isActive ? Colors.white : AppColors.gray500,
                    ),
                  ),
                  
                  // Badge
                  if (widget.badgeCount > 0)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            widget.badgeCount > 99 ? '99+' : '${widget.badgeCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              
              const SizedBox(height: 4),
              
              // Label (only for active tab)
              AnimatedOpacity(
                opacity: isActive ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue,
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
