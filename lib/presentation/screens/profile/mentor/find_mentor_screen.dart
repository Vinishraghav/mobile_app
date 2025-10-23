import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/mentor_model.dart';
import '../../../widgets/common/custom_toast.dart';
import 'book_mentor_session_screen.dart';

/// FindMentorScreen - Search and browse mentors
class FindMentorScreen extends StatefulWidget {
  const FindMentorScreen({super.key});

  @override
  State<FindMentorScreen> createState() => _FindMentorScreenState();
}

class _FindMentorScreenState extends State<FindMentorScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All Subjects';
  late List<Mentor> _allMentors;
  late List<Mentor> _filteredMentors;

  final List<String> _filterOptions = [
    'All Subjects',
    'Web Development',
    'AI/ML',
    'Business',
    'Design',
  ];

  @override
  void initState() {
    super.initState();
    _allMentors = _getSampleMentors();
    _filteredMentors = _allMentors;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Mentor> _getSampleMentors() {
    return [
      Mentor(
        id: 'mentor_1',
        name: 'Sarah Johnson',
        photoUrl: null,
        title: 'Full Stack Developer',
        expertise: 'Web Development',
        yearsExperience: 5,
        rating: 4.9,
        reviewCount: 127,
        bio: 'Specializes in React, Node.js, and System Design interviews',
        pricePerHour: 500,
        specialties: ['React', 'Node.js', 'System Design', 'JavaScript'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_2',
        name: 'Dr. Rajesh Kumar',
        photoUrl: null,
        title: 'AI Research Scientist',
        expertise: 'AI/ML',
        yearsExperience: 8,
        rating: 5.0,
        reviewCount: 89,
        bio: 'Machine Learning expert with focus on NLP and Computer Vision',
        pricePerHour: 800,
        specialties: ['Machine Learning', 'Deep Learning', 'Python', 'TensorFlow'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_3',
        name: 'Emily Chen',
        photoUrl: null,
        title: 'UX/UI Designer',
        expertise: 'Design',
        yearsExperience: 6,
        rating: 4.8,
        reviewCount: 156,
        bio: 'Product designer passionate about user-centered design',
        pricePerHour: 600,
        specialties: ['Figma', 'User Research', 'Prototyping', 'Design Systems'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_4',
        name: 'Michael Anderson',
        photoUrl: null,
        title: 'Business Consultant',
        expertise: 'Business',
        yearsExperience: 10,
        rating: 4.7,
        reviewCount: 203,
        bio: 'Helping startups scale and build sustainable business models',
        pricePerHour: 1000,
        specialties: ['Strategy', 'Marketing', 'Fundraising', 'Operations'],
        isAvailable: false,
      ),
      Mentor(
        id: 'mentor_5',
        name: 'Priya Sharma',
        photoUrl: null,
        title: 'Mobile Developer',
        expertise: 'Web Development',
        yearsExperience: 4,
        rating: 4.9,
        reviewCount: 94,
        bio: 'Flutter and React Native expert with focus on performance',
        pricePerHour: 450,
        specialties: ['Flutter', 'React Native', 'Dart', 'Mobile UI'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_6',
        name: 'David Martinez',
        photoUrl: null,
        title: 'Data Scientist',
        expertise: 'AI/ML',
        yearsExperience: 7,
        rating: 4.8,
        reviewCount: 112,
        bio: 'Data analysis, visualization, and ML model deployment expert',
        pricePerHour: 700,
        specialties: ['Data Analysis', 'SQL', 'Python', 'Statistics'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_7',
        name: 'Lisa Thompson',
        photoUrl: null,
        title: 'Product Manager',
        expertise: 'Business',
        yearsExperience: 9,
        rating: 4.9,
        reviewCount: 178,
        bio: 'Tech product management and roadmap planning specialist',
        pricePerHour: 850,
        specialties: ['Product Strategy', 'Agile', 'User Stories', 'Analytics'],
        isAvailable: true,
      ),
      Mentor(
        id: 'mentor_8',
        name: 'Alex Wong',
        photoUrl: null,
        title: 'UI/UX Engineer',
        expertise: 'Design',
        yearsExperience: 5,
        rating: 4.7,
        reviewCount: 87,
        bio: 'Bridge between design and development, focusing on CSS/animations',
        pricePerHour: 550,
        specialties: ['CSS', 'Animation', 'Responsive Design', 'Accessibility'],
        isAvailable: true,
      ),
    ];
  }

  void _filterMentors(String query) {
    setState(() {
      _filteredMentors = _allMentors.where((mentor) {
        final matchesSearch = query.isEmpty ||
            mentor.name.toLowerCase().contains(query.toLowerCase()) ||
            mentor.title.toLowerCase().contains(query.toLowerCase()) ||
            mentor.expertise.toLowerCase().contains(query.toLowerCase());

        final matchesFilter = _selectedFilter == 'All Subjects' ||
            mentor.expertise == _selectedFilter;

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Find a Mentor'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: _filteredMentors.isEmpty
                ? _buildEmptyState()
                : _buildMentorList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: TextField(
        controller: _searchController,
        onChanged: _filterMentors,
        decoration: InputDecoration(
          hintText: 'Search by name, expertise, or subject...',
          hintStyle: TextStyle(color: AppColors.gray400),
          prefixIcon: Icon(Icons.search, color: AppColors.gray500),
          filled: true,
          fillColor: AppColors.gray50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      height: 60,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _filterOptions.length,
        itemBuilder: (context, index) {
          final filter = _filterOptions[index];
          final isSelected = _selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                  _filterMentors(_searchController.text);
                });
              },
              backgroundColor: Colors.white,
              selectedColor: AppColors.primaryBlue.withOpacity(0.1),
              checkmarkColor: AppColors.primaryBlue,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primaryBlue : AppColors.gray700,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              side: BorderSide(
                color: isSelected ? AppColors.primaryBlue : AppColors.gray300,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMentorList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredMentors.length,
      itemBuilder: (context, index) {
        return _buildMentorCard(_filteredMentors[index], index);
      },
    );
  }

  Widget _buildMentorCard(Mentor mentor, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.primaryBlue,
                    child: Text(
                      mentor.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 12),
                  
                  // Name and title
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mentor.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          mentor.title,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Availability badge
                  if (!mentor.isAvailable)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.gray300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Busy',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray700,
                        ),
                      ),
                    ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Rating and experience
              Row(
                children: [
                  Row(
                    children: List.generate(5, (i) {
                      return Icon(
                        i < mentor.rating.floor()
                            ? Icons.star
                            : Icons.star_border,
                        size: 16,
                        color: Colors.amber,
                      );
                    }),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${mentor.ratingDisplay} (${mentor.reviewCount})',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${mentor.yearsExperience} years exp',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Bio
              Text(
                mentor.bio,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 12),
              
              // Specialties
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: mentor.specialties.take(4).map((specialty) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.gray100,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      specialty,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.gray700,
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 12),
              
              // Price and book button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text(
                        '💰 ',
                        style: TextStyle(fontSize: 16),
                      ),
                      Text(
                        mentor.priceDisplay,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  
                  ElevatedButton(
                    onPressed: mentor.isAvailable
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    BookMentorSessionScreen(mentor: mentor),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Book Session',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ).animate().fadeIn(delay: (index * 50).ms).slideY(begin: 0.1, end: 0),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '🔍',
            style: TextStyle(fontSize: 64, color: AppColors.gray400),
          ),
          const SizedBox(height: 16),
          Text(
            'No mentors found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
