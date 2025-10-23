// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_roadmap_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LearningRoadmapModelAdapter extends TypeAdapter<LearningRoadmapModel> {
  @override
  final int typeId = 21;

  @override
  LearningRoadmapModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LearningRoadmapModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      category: fields[3] as String,
      difficulty: fields[4] as RoadmapDifficulty,
      modules: (fields[5] as List).cast<RoadmapModule>(),
      progress: fields[6] as double,
      createdAt: fields[7] as DateTime,
      creatorId: fields[8] as String,
      estimatedHours: fields[9] as int,
      prerequisites: (fields[10] as List).cast<String>(),
      metadata: (fields[11] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, LearningRoadmapModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.difficulty)
      ..writeByte(5)
      ..write(obj.modules)
      ..writeByte(6)
      ..write(obj.progress)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.creatorId)
      ..writeByte(9)
      ..write(obj.estimatedHours)
      ..writeByte(10)
      ..write(obj.prerequisites)
      ..writeByte(11)
      ..write(obj.metadata);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LearningRoadmapModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RoadmapModuleAdapter extends TypeAdapter<RoadmapModule> {
  @override
  final int typeId = 22;

  @override
  RoadmapModule read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RoadmapModule(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      lessons: (fields[3] as List).cast<RoadmapLesson>(),
      order: fields[4] as int,
      isCompleted: fields[5] as bool,
      progress: fields[6] as double,
      resources: (fields[7] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, RoadmapModule obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.lessons)
      ..writeByte(4)
      ..write(obj.order)
      ..writeByte(5)
      ..write(obj.isCompleted)
      ..writeByte(6)
      ..write(obj.progress)
      ..writeByte(7)
      ..write(obj.resources);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoadmapModuleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RoadmapLessonAdapter extends TypeAdapter<RoadmapLesson> {
  @override
  final int typeId = 23;

  @override
  RoadmapLesson read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RoadmapLesson(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      type: fields[3] as LessonType,
      content: fields[4] as String,
      videoUrl: fields[5] as String?,
      resources: (fields[6] as List).cast<String>(),
      durationMinutes: fields[7] as int,
      order: fields[8] as int,
      isCompleted: fields[9] as bool,
      completedAt: fields[10] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, RoadmapLesson obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.content)
      ..writeByte(5)
      ..write(obj.videoUrl)
      ..writeByte(6)
      ..write(obj.resources)
      ..writeByte(7)
      ..write(obj.durationMinutes)
      ..writeByte(8)
      ..write(obj.order)
      ..writeByte(9)
      ..write(obj.isCompleted)
      ..writeByte(10)
      ..write(obj.completedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoadmapLessonAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RoadmapDifficultyAdapter extends TypeAdapter<RoadmapDifficulty> {
  @override
  final int typeId = 24;

  @override
  RoadmapDifficulty read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return RoadmapDifficulty.beginner;
      case 1:
        return RoadmapDifficulty.intermediate;
      case 2:
        return RoadmapDifficulty.advanced;
      default:
        return RoadmapDifficulty.beginner;
    }
  }

  @override
  void write(BinaryWriter writer, RoadmapDifficulty obj) {
    switch (obj) {
      case RoadmapDifficulty.beginner:
        writer.writeByte(0);
        break;
      case RoadmapDifficulty.intermediate:
        writer.writeByte(1);
        break;
      case RoadmapDifficulty.advanced:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoadmapDifficultyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LessonTypeAdapter extends TypeAdapter<LessonType> {
  @override
  final int typeId = 25;

  @override
  LessonType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return LessonType.text;
      case 1:
        return LessonType.video;
      case 2:
        return LessonType.interactive;
      case 3:
        return LessonType.quiz;
      default:
        return LessonType.text;
    }
  }

  @override
  void write(BinaryWriter writer, LessonType obj) {
    switch (obj) {
      case LessonType.text:
        writer.writeByte(0);
        break;
      case LessonType.video:
        writer.writeByte(1);
        break;
      case LessonType.interactive:
        writer.writeByte(2);
        break;
      case LessonType.quiz:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LessonTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
