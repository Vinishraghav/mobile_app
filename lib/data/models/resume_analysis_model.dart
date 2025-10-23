/// ResumeAnalysis model for AI resume review
class ResumeAnalysis {
  final int score;
  final List<String> strengths;
  final List<String> improvements;
  final List<String> criticalIssues;
  final String summary;
  final DateTime analyzedAt;

  ResumeAnalysis({
    required this.score,
    required this.strengths,
    required this.improvements,
    required this.criticalIssues,
    required this.summary,
    required this.analyzedAt,
  });

  // Get score color based on value
  String get scoreColor {
    if (score >= 80) return 'green';
    if (score >= 60) return 'yellow';
    return 'red';
  }

  // Get score emoji
  String get scoreEmoji {
    if (score >= 90) return '🎯';
    if (score >= 80) return '👍';
    if (score >= 70) return '👌';
    if (score >= 60) return '⚠️';
    return '❌';
  }

  // Get grade
  String get grade {
    if (score >= 90) return 'A+';
    if (score >= 80) return 'A';
    if (score >= 70) return 'B';
    if (score >= 60) return 'C';
    return 'D';
  }
}
