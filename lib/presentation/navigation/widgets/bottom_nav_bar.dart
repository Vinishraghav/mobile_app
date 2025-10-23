import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/study_hub_theme.dart';

class BottomNavBar extends ConsumerWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // For now, use a simple index-based approach
    // In a full implementation, this would read from the current route
    final currentLocation = GoRouterState.of(context).matchedLocation;

    int getCurrentIndex() {
      if (currentLocation.startsWith('/home')) return 0;
      if (currentLocation.startsWith('/groups')) return 1;
      if (currentLocation.startsWith('/ai-chat')) return 2;
      if (currentLocation.startsWith('/challenges')) return 3;
      if (currentLocation.startsWith('/profile')) return 4;
      return 0;
    }

    final currentIndex = getCurrentIndex();

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: StudyHubColors.surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: StudyHubColors.gray900.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _NavItem(
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            label: 'Home',
            isSelected: currentIndex == 0,
            onTap: () => context.go('/home'),
          ),
          _NavItem(
            icon: Icons.group_outlined,
            selectedIcon: Icons.group,
            label: 'Groups',
            isSelected: currentIndex == 1,
            onTap: () => context.go('/groups'),
          ),
          _NavItem(
            icon: Icons.auto_awesome_outlined,
            selectedIcon: Icons.auto_awesome,
            label: 'AI Chat',
            isSelected: currentIndex == 2,
            onTap: () => context.go('/ai-chat'),
          ),
          _NavItem(
            icon: Icons.emoji_events_outlined,
            selectedIcon: Icons.emoji_events,
            label: 'Challenges',
            isSelected: currentIndex == 3,
            onTap: () => context.go('/challenges'),
          ),
          _NavItem(
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
            label: 'Profile',
            isSelected: currentIndex == 4,
            onTap: () => context.go('/profile'),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) {
          setState(() {
            _isPressed = true;
          });
        },
        onTapUp: (_) {
          setState(() {
            _isPressed = false;
          });
          widget.onTap();
        },
        onTapCancel: () {
          setState(() {
            _isPressed = false;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? StudyHubColors.primaryColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                duration: const Duration(milliseconds: 150),
                scale: _isPressed ? 0.9 : 1.0,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.isSelected
                        ? StudyHubColors.primaryColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.isSelected ? widget.selectedIcon : widget.icon,
                    color: widget.isSelected
                        ? StudyHubColors.textInverse
                        : StudyHubColors.textTertiary,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.label,
                style: StudyHubTextStyles.caption.copyWith(
                  color: widget.isSelected
                      ? StudyHubColors.primaryColor
                      : StudyHubColors.textTertiary,
                  fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
