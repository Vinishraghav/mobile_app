import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/base/base_screen.dart';
import '../../widgets/common/studyhub_button.dart';
import '../../../core/theme/study_hub_theme.dart';

class StudyGroupScreen extends BaseStatefulScreen {
  final String groupId;

  const StudyGroupScreen({super.key, required this.groupId});

  @override
  String get screenName => 'study_group';

  @override
  BaseStatefulScreenState createState() => _StudyGroupScreenState();
}

class _StudyGroupScreenState extends BaseStatefulScreenState<StudyGroupScreen> {
  @override
  Widget buildBody(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
            child: Column(
              children: [
                // Back button and title
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: StudyHubColors.textInverse,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: StudyHubColors.surfaceColor.withOpacity(0.2),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Full Stack Development',
                        style: StudyHubTextStyles.headline5.copyWith(
                          color: StudyHubColors.textInverse,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.more_vert,
                        color: StudyHubColors.textInverse,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: StudyHubColors.surfaceColor.withOpacity(0.2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Group info
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: StudyHubColors.surfaceColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF5B6EFF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.code,
                          color: StudyHubColors.textInverse,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Full Stack Development',
                              style: StudyHubTextStyles.body1.copyWith(
                                color: StudyHubColors.textInverse,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '234 members • Web Development',
                              style: StudyHubTextStyles.body2.copyWith(
                                color: StudyHubColors.textInverse.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: StudyHubColors.successColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'JOINED',
                          style: StudyHubTextStyles.overline.copyWith(
                            color: StudyHubColors.textInverse,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Tab bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: StudyHubColors.surfaceColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              indicatorColor: StudyHubColors.primaryColor,
              labelColor: StudyHubColors.primaryColor,
              unselectedLabelColor: StudyHubColors.textSecondary,
              labelStyle: StudyHubTextStyles.body1.copyWith(
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: StudyHubTextStyles.body1,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'Members'),
                Tab(text: 'Events'),
              ],
            ),
          ),

          // Tab content
          const Expanded(
            child: TabBarView(
              children: [
                _PostsTab(),
                _MembersTab(),
                _EventsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: StudyHubColors.surfaceColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: StudyHubShadows.small,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: StudyHubColors.gray300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.person, color: StudyHubColors.textSecondary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'John Doe',
                          style: StudyHubTextStyles.body1.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '2 hours ago',
                          style: StudyHubTextStyles.body3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Just completed the React hooks tutorial! The useEffect and useState concepts are now much clearer. Thanks everyone for the helpful discussions in our last session.',
                style: StudyHubTextStyles.body1,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.thumb_up_outlined, size: 20),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 4),
                  Text('24', style: StudyHubTextStyles.body3),
                  const SizedBox(width: 16),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.comment_outlined, size: 20),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 4),
                  Text('8', style: StudyHubTextStyles.body3),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MembersTab extends StatelessWidget {
  const _MembersTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 20,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: StudyHubColors.surfaceColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: StudyHubColors.gray300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.person, color: StudyHubColors.textSecondary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Member ${index + 1}',
                      style: StudyHubTextStyles.body1.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      index == 0 ? 'Group Admin' : 'Member',
                      style: StudyHubTextStyles.body3,
                    ),
                  ],
                ),
              ),
              if (index == 0) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: StudyHubColors.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'ADMIN',
                    style: StudyHubTextStyles.overline.copyWith(
                      color: StudyHubColors.textInverse,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _EventsTab extends StatelessWidget {
  const _EventsTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: StudyHubColors.surfaceColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: StudyHubShadows.small,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: StudyHubColors.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.event,
                      color: StudyHubColors.textInverse,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weekly Study Session ${index + 1}',
                          style: StudyHubTextStyles.headline6,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tomorrow at 7:00 PM',
                          style: StudyHubTextStyles.body2,
                        ),
                        Text(
                          '${10 + index} members attending',
                          style: StudyHubTextStyles.body3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Join us for our weekly study session where we\'ll be discussing advanced React patterns and best practices. Bring your questions!',
                style: StudyHubTextStyles.body1,
              ),
              const SizedBox(height: 16),
              StudyHubButton(
                text: 'RSVP',
                onPressed: () {},
                size: ButtonSize.small,
                variant: ButtonVariant.outline,
              ),
            ],
          ),
        );
      },
    );
  }
}
