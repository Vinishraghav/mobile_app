import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// BottomNavBar - 4-tab bottom navigation (WhatsApp-style)
///
/// Features:
/// - 4 tabs: Chats, Discover, Learn, Profile
/// - Active tab with gradient circle background
/// - Tap animations
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabTapped;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56, // Standard bottom nav height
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
              icon: Icons.chat_bubble,
              label: 'Chats',
              index: 0,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.search,
              label: 'Discover',
              index: 1,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.school,
              label: 'Learn',
              index: 2,
              currentIndex: currentIndex,
              onTap: onTabTapped,
            ),
            _NavBarItem(
              icon: Icons.person,
              label: 'Profile',
              index: 3,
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

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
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
      child: SizedBox(
        height: 44, // Match constraint exactly
        child: AnimatedScale(
          scale: _isPressed ? 0.9 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon with reduced size and spacing
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isActive ? 32 : 24,
                height: isActive ? 32 : 24,
                decoration: isActive
                    ? const BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      )
                    : null,
                child: Icon(
                  widget.icon,
                  size: isActive ? 18 : 16,
                  color: isActive ? Colors.white : AppColors.gray500,
                ),
              ),

              // Minimal gap between icon and text
              if (isActive) const SizedBox(height: 2),

              // Label (only for active tab)
              AnimatedOpacity(
                opacity: isActive ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryBlue,
                    height: 1.0,
                    letterSpacing: 0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
