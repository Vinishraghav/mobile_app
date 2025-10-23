// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ResumeReviewModelAdapter extends TypeAdapter<ResumeReviewModel> {
  @override
  final int typeId = 17;

  @override
  ResumeReviewModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResumeReviewModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      fileName: fields[2] as String,
      fileUrl: fields[3] as String,
      fileType: fields[4] as String,
      uploadedAt: fields[5] as DateTime,
      status: fields[6] as ReviewStatus,
      reviewedAt: fields[7] as DateTime?,
      overallScore: fields[8] as double,
      feedback: fields[9] as ResumeFeedback,
      isDownloadable: fields[10] as bool,
      downloadUrl: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ResumeReviewModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.fileName)
      ..writeByte(3)
      ..write(obj.fileUrl)
      ..writeByte(4)
      ..write(obj.fileType)
      ..writeByte(5)
      ..write(obj.uploadedAt)
      ..writeByte(6)
      ..write(obj.status)
      ..writeByte(7)
      ..write(obj.reviewedAt)
      ..writeByte(8)
      ..write(obj.overallScore)
      ..writeByte(9)
      ..write(obj.feedback)
      ..writeByte(10)
      ..write(obj.isDownloadable)
      ..writeByte(11)
      ..write(obj.downloadUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResumeReviewModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ResumeFeedbackAdapter extends TypeAdapter<ResumeFeedback> {
  @override
  final int typeId = 18;

  @override
  ResumeFeedback read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResumeFeedback(
      overallScore: fields[0] as double,
      summary: fields[1] as String,
      sections: (fields[2] as List).cast<FeedbackSection>(),
      strengths: (fields[3] as List).cast<String>(),
      improvements: (fields[4] as List).cast<String>(),
      suggestions: (fields[5] as List).cast<String>(),
      scores: (fields[6] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, ResumeFeedback obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.overallScore)
      ..writeByte(1)
      ..write(obj.summary)
      ..writeByte(2)
      ..write(obj.sections)
      ..writeByte(3)
      ..write(obj.strengths)
      ..writeByte(4)
      ..write(obj.improvements)
      ..writeByte(5)
      ..write(obj.suggestions)
      ..writeByte(6)
      ..write(obj.scores);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResumeFeedbackAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FeedbackSectionAdapter extends TypeAdapter<FeedbackSection> {
  @override
  final int typeId = 19;

  @override
  FeedbackSection read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FeedbackSection(
      title: fields[0] as String,
      score: fields[1] as double,
      feedback: fields[2] as String,
      suggestions: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, FeedbackSection obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.score)
      ..writeByte(2)
      ..write(obj.feedback)
      ..writeByte(3)
      ..write(obj.suggestions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedbackSectionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ReviewStatusAdapter extends TypeAdapter<ReviewStatus> {
  @override
  final int typeId = 20;

  @override
  ReviewStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ReviewStatus.pending;
      case 1:
        return ReviewStatus.inProgress;
      case 2:
        return ReviewStatus.completed;
      case 3:
        return ReviewStatus.failed;
      default:
        return ReviewStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, ReviewStatus obj) {
    switch (obj) {
      case ReviewStatus.pending:
        writer.writeByte(0);
        break;
      case ReviewStatus.inProgress:
        writer.writeByte(1);
        break;
      case ReviewStatus.completed:
        writer.writeByte(2);
        break;
      case ReviewStatus.failed:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReviewStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
