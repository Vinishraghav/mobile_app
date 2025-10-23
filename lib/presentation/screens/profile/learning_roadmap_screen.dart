import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/learning_module_model.dart';
import '../../widgets/common/custom_toast.dart';

/// LearningRoadmapScreen - Visual timeline of learning modules
class LearningRoadmapScreen extends StatefulWidget {
  const LearningRoadmapScreen({super.key});

  @override
  State<LearningRoadmapScreen> createState() => _LearningRoadmapScreenState();
}

class _LearningRoadmapScreenState extends State<LearningRoadmapScreen> {
  late List<LearningModule> _modules;
  double _overallProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _modules = _getSampleModules();
    _calculateOverallProgress();
  }

  void _calculateOverallProgress() {
    if (_modules.isEmpty) {
      _overallProgress = 0.0;
      return;
    }

    double totalProgress = 0.0;
    for (var module in _modules) {
      totalProgress += module.progress;
    }
    _overallProgress = totalProgress / _modules.length;
  }

  List<LearningModule> _getSampleModules() {
    return [
      LearningModule(
        id: 'module_1',
        title: 'HTML & CSS Fundamentals',
        description: 'Master the basics of web structure and styling',
        videoCount: 10,
        quizCount: 5,
        duration: '3h 20m',
        progress: 1.0,
        isCompleted: true,
        certificateUrl: 'https://certificate.example.com/html-css',
      ),
      LearningModule(
        id: 'module_2',
        title: 'JavaScript Basics',
        description: 'Learn core JavaScript concepts and ES6+ features',
        videoCount: 15,
        quizCount: 7,
        duration: '5h 10m',
        progress: 1.0,
        isCompleted: true,
        certificateUrl: 'https://certificate.example.com/javascript',
      ),
      LearningModule(
        id: 'module_3',
        title: 'React Fundamentals',
        description: 'Build modern UIs with React components and hooks',
        videoCount: 12,
        quizCount: 6,
        duration: '4h',
        progress: 0.45,
        isCompleted: false,
      ),
      LearningModule(
        id: 'module_4',
        title: 'Node.js & Express',
        description: 'Create backend APIs with Node.js and Express',
        videoCount: 10,
        quizCount: 5,
        duration: '3h 45m',
        progress: 0.20,
        isCompleted: false,
      ),
      LearningModule(
        id: 'module_5',
        title: 'MongoDB & Databases',
        description: 'Learn NoSQL databases and data modeling',
        videoCount: 8,
        quizCount: 4,
        duration: '2h 50m',
        progress: 0.0,
        isLocked: true,
      ),
      LearningModule(
        id: 'module_6',
        title: 'REST APIs & Authentication',
        description: 'Build secure APIs with JWT and OAuth',
        videoCount: 9,
        quizCount: 4,
        duration: '3h 15m',
        progress: 0.0,
        isLocked: true,
      ),
      LearningModule(
        id: 'module_7',
        title: 'Advanced React & State',
        description: 'Master Redux, Context API, and advanced patterns',
        videoCount: 14,
        quizCount: 6,
        duration: '4h 30m',
        progress: 0.0,
        isLocked: true,
      ),
      LearningModule(
        id: 'module_8',
        title: 'Full Stack Project',
        description: 'Build and deploy a complete full-stack application',
        videoCount: 20,
        quizCount: 8,
        duration: '8h',
        progress: 0.0,
        isLocked: true,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('My Learning Roadmap'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildProgressHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _modules.length,
              itemBuilder: (context, index) {
                return _buildModuleCard(_modules[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Overall Progress',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${(_overallProgress * 100).round()}%',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _overallProgress,
              backgroundColor: Colors.white.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 8,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildModuleCard(LearningModule module, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator
          Column(
            children: [
              _buildStatusIcon(module),
              if (index < _modules.length - 1)
                Container(
                  width: 2,
                  height: 60,
                  color: module.isCompleted
                      ? AppColors.success
                      : AppColors.gray300,
                ),
            ],
          ),
          
          const SizedBox(width: 16),
          
          // Module card
          Expanded(
            child: GestureDetector(
              onTap: module.isLocked
                  ? null
                  : () {
                      CustomToast.show(
                        context,
                        module.isCompleted
                            ? 'Reviewing module: ${module.title}'
                            : 'Continuing: ${module.title}',
                        ToastType.info,
                      );
                    },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: module.isCompleted
                        ? AppColors.success.withOpacity(0.3)
                        : (module.isLocked
                            ? AppColors.gray300
                            : AppColors.primaryBlue.withOpacity(0.3)),
                    width: 2,
                  ),
                  boxShadow: module.isLocked
                      ? []
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          module.statusIcon,
                          style: const TextStyle(fontSize: 20),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            module.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: module.isLocked
                                  ? AppColors.gray500
                                  : Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    if (!module.isLocked) ...[
                      const SizedBox(height: 8),
                      
                      Text(
                        module.description,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Progress bar
                      if (!module.isCompleted)
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Progress',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  '${module.progressPercentage}%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: module.progress,
                                backgroundColor: AppColors.gray200,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.primaryBlue,
                                ),
                                minHeight: 6,
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      
                      // Stats
                      Row(
                        children: [
                          _buildStatChip(
                            '${module.videoCount} videos',
                            Icons.play_circle_outline,
                          ),
                          const SizedBox(width: 8),
                          _buildStatChip(
                            '${module.quizCount} quizzes',
                            Icons.quiz_outlined,
                          ),
                          const SizedBox(width: 8),
                          _buildStatChip(
                            module.duration,
                            Icons.access_time,
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Action button
                      if (module.isCompleted)
                        OutlinedButton(
                          onPressed: () {
                            CustomToast.show(
                              context,
                              'Downloading certificate...',
                              ToastType.success,
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.success),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.download, size: 16, color: AppColors.success),
                              const SizedBox(width: 6),
                              Text(
                                'View Certificate',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.success,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              CustomToast.show(
                                context,
                                module.progress > 0
                                    ? 'Continuing module...'
                                    : 'Starting module...',
                                ToastType.info,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              module.progress > 0
                                  ? 'Continue Learning'
                                  : 'Start Learning',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ] else ...[
                      const SizedBox(height: 8),
                      Text(
                        'Complete previous modules to unlock',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildStatChip(
                            '${module.videoCount} videos',
                            Icons.play_circle_outline,
                            isLocked: true,
                          ),
                          const SizedBox(width: 8),
                          _buildStatChip(
                            module.duration,
                            Icons.access_time,
                            isLocked: true,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1, end: 0),
    );
  }

  Widget _buildStatusIcon(LearningModule module) {
    if (module.isCompleted) {
      return Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.success,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.check,
          color: Colors.white,
          size: 20,
        ),
      );
    } else if (module.isLocked) {
      return Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.gray300,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.lock,
          color: AppColors.gray600,
          size: 18,
        ),
      );
    } else {
      return Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.primaryBlue,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      );
    }
  }

  Widget _buildStatChip(String text, IconData icon, {bool isLocked = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isLocked ? AppColors.gray100 : AppColors.gray50,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: isLocked ? AppColors.gray500 : AppColors.gray600,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              color: isLocked ? AppColors.gray500 : AppColors.gray700,
            ),
          ),
        ],
      ),
    );
  }
}
