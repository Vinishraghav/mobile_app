import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resume_model.g.dart';

@HiveType(typeId: 17)
class ResumeReviewModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String fileName;

  @HiveField(3)
  final String fileUrl;

  @HiveField(4)
  final String fileType;

  @HiveField(5)
  final DateTime uploadedAt;

  @HiveField(6)
  final ReviewStatus status;

  @HiveField(7)
  final DateTime? reviewedAt;

  @HiveField(8)
  final double overallScore;

  @HiveField(9)
  final ResumeFeedback feedback;

  @HiveField(10)
  final bool isDownloadable;

  @HiveField(11)
  final String? downloadUrl;

  const ResumeReviewModel({
    required this.id,
    required this.userId,
    required this.fileName,
    required this.fileUrl,
    required this.fileType,
    required this.uploadedAt,
    required this.status,
    this.reviewedAt,
    this.overallScore = 0.0,
    required this.feedback,
    this.isDownloadable = false,
    this.downloadUrl,
  });

  // Simplified constructor without JSON serialization
  factory ResumeReviewModel.create({
    required String id,
    required String userId,
    required String fileName,
    required String fileUrl,
    required String fileType,
    required DateTime uploadedAt,
    required ReviewStatus status,
    DateTime? reviewedAt,
    double? overallScore,
    required ResumeFeedback feedback,
    bool? isDownloadable,
    String? downloadUrl,
  }) {
    return ResumeReviewModel(
      id: id,
      userId: userId,
      fileName: fileName,
      fileUrl: fileUrl,
      fileType: fileType,
      uploadedAt: uploadedAt,
      status: status,
      reviewedAt: reviewedAt,
      overallScore: overallScore ?? 0.0,
      feedback: feedback,
      isDownloadable: isDownloadable ?? false,
      downloadUrl: downloadUrl,
    );
  }

  ResumeReviewModel copyWith({
    String? id,
    String? userId,
    String? fileName,
    String? fileUrl,
    String? fileType,
    DateTime? uploadedAt,
    ReviewStatus? status,
    DateTime? reviewedAt,
    double? overallScore,
    ResumeFeedback? feedback,
    bool? isDownloadable,
    String? downloadUrl,
  }) {
    return ResumeReviewModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      fileName: fileName ?? this.fileName,
      fileUrl: fileUrl ?? this.fileUrl,
      fileType: fileType ?? this.fileType,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      status: status ?? this.status,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      overallScore: overallScore ?? this.overallScore,
      feedback: feedback ?? this.feedback,
      isDownloadable: isDownloadable ?? this.isDownloadable,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }
}

@HiveType(typeId: 18)
class ResumeFeedback extends HiveObject {
  @HiveField(0)
  final double overallScore;

  @HiveField(1)
  final String summary;

  @HiveField(2)
  final List<FeedbackSection> sections;

  @HiveField(3)
  final List<String> strengths;

  @HiveField(4)
  final List<String> improvements;

  @HiveField(5)
  final List<String> suggestions;

  @HiveField(6)
  final Map<String, dynamic> scores;

  const ResumeFeedback({
    required this.overallScore,
    required this.summary,
    required this.sections,
    this.strengths = const [],
    this.improvements = const [],
    this.suggestions = const [],
    this.scores = const {},
  });

  // Simplified constructor without JSON serialization
  factory ResumeFeedback.create({
    required double overallScore,
    required String summary,
    required List<FeedbackSection> sections,
    List<String>? strengths,
    List<String>? improvements,
    List<String>? suggestions,
    Map<String, dynamic>? scores,
  }) {
    return ResumeFeedback(
      overallScore: overallScore,
      summary: summary,
      sections: sections,
      strengths: strengths ?? const [],
      improvements: improvements ?? const [],
      suggestions: suggestions ?? const [],
      scores: scores ?? const {},
    );
  }
}

@HiveType(typeId: 19)
class FeedbackSection extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final double score;

  @HiveField(2)
  final String feedback;

  @HiveField(3)
  final List<String> suggestions;

  const FeedbackSection({
    required this.title,
    required this.score,
    required this.feedback,
    this.suggestions = const [],
  });

  // Simplified constructor without JSON serialization
  factory FeedbackSection.create({
    required String title,
    required double score,
    required String feedback,
    List<String>? suggestions,
  }) {
    return FeedbackSection(
      title: title,
      score: score,
      feedback: feedback,
      suggestions: suggestions ?? const [],
    );
  }
}

@HiveType(typeId: 20)
enum ReviewStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  inProgress,

  @HiveField(2)
  completed,

  @HiveField(3)
  failed,
}
