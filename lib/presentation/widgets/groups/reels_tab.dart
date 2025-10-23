import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/reel_model.dart';
import '../common/custom_toast.dart';
import '../../screens/groups/reel_player_screen.dart';

/// ReelsTab - Video reels grid
class ReelsTab extends StatelessWidget {
  final String groupId;

  const ReelsTab({super.key, required this.groupId});

  List<Reel> _getSampleReels() {
    final now = DateTime.now();
    return [
      Reel(
        id: '1',
        title: '60s Explanation: REST APIs',
        creator: 'Sarah Johnson',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 45,
        views: 234,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      Reel(
        id: '2',
        title: 'Quick Tip: useState Hook',
        creator: 'Mike Chen',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 30,
        views: 189,
        createdAt: now.subtract(const Duration(days: 4)),
      ),
      Reel(
        id: '3',
        title: 'Understanding useEffect',
        creator: 'Emma Wilson',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 52,
        views: 312,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
      Reel(
        id: '4',
        title: 'React Context API Tutorial',
        creator: 'Sarah Johnson',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 58,
        views: 276,
        createdAt: now.subtract(const Duration(days: 7)),
      ),
      Reel(
        id: '5',
        title: 'Component Lifecycle Explained',
        creator: 'Mike Chen',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 42,
        views: 198,
        createdAt: now.subtract(const Duration(days: 10)),
      ),
      Reel(
        id: '6',
        title: 'Custom Hooks Deep Dive',
        creator: 'Emma Wilson',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 48,
        views: 245,
        createdAt: now.subtract(const Duration(days: 12)),
      ),
      Reel(
        id: '7',
        title: 'Redux vs Context API',
        creator: 'Sarah Johnson',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 55,
        views: 289,
        createdAt: now.subtract(const Duration(days: 14)),
      ),
      Reel(
        id: '8',
        title: 'React Performance Tips',
        creator: 'Mike Chen',
        thumbnailUrl: null,
        videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        duration: 38,
        views: 201,
        createdAt: now.subtract(const Duration(days: 16)),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final reels = _getSampleReels();

    if (reels.isEmpty) {
      return _buildEmptyState(context);
    }

    return Stack(
      children: [
        GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: reels.length,
          itemBuilder: (context, index) {
            return _buildReelCard(context, reels[index], index);
          },
        ),
        _buildCreateReelFAB(context),
      ],
    );
  }

  Widget _buildReelCard(BuildContext context, Reel reel, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ReelPlayerScreen(reel: reel),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Gradient placeholder thumbnail
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryBlue.withOpacity(0.8),
                      AppColors.accentPurple.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              
              // Play icon
              Center(
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow,
                    color: AppColors.primaryBlue,
                    size: 32,
                  ),
                ),
              ),
              
              // Duration and views overlay
              Positioned(
                left: 8,
                right: 8,
                bottom: 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Duration
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        reel.formattedDuration,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    
                    // Views
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.visibility,
                            size: 10,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${reel.views}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: (index * 50).ms).scale(begin: const Offset(0.9, 0.9));
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '🎬',
            style: TextStyle(fontSize: 64, color: AppColors.gray400),
          ),
          const SizedBox(height: 16),
          Text(
            'No reels yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create the first educational reel!',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              CustomToast.show(
                context,
                'Create reel coming soon!',
                ToastType.info,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Create Reel',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreateReelFAB(BuildContext context) {
    return Positioned(
      right: 16,
      bottom: 16,
      child: FloatingActionButton(
        onPressed: () {
          CustomToast.show(
            context,
            'Create reel coming soon!',
            ToastType.info,
          );
        },
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.videocam, color: Colors.white),
      ).animate().scale(delay: 300.ms, duration: 500.ms, curve: Curves.elasticOut),
    );
  }
}
