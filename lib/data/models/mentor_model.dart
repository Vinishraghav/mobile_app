/// Mentor model for mentor system
class Mentor {
  final String id;
  final String name;
  final String? photoUrl;
  final String title;
  final String expertise;
  final int yearsExperience;
  final double rating;
  final int reviewCount;
  final String bio;
  final int pricePerHour;
  final List<String> specialties;
  final bool isAvailable;

  Mentor({
    required this.id,
    required this.name,
    this.photoUrl,
    required this.title,
    required this.expertise,
    required this.yearsExperience,
    required this.rating,
    required this.reviewCount,
    required this.bio,
    required this.pricePerHour,
    required this.specialties,
    this.isAvailable = true,
  });

  // Get initials for avatar
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 1).toUpperCase();
  }

  // Format rating display
  String get ratingDisplay => rating.toStringAsFixed(1);

  // Format price display
  String get priceDisplay => '₹$pricePerHour/hour';
}
