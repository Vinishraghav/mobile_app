// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MentorModelAdapter extends TypeAdapter<MentorModel> {
  @override
  final int typeId = 13;

  @override
  MentorModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MentorModel(
      id: fields[0] as String,
      name: fields[1] as String,
      title: fields[2] as String,
      company: fields[3] as String,
      avatarUrl: fields[4] as String,
      bio: fields[5] as String,
      specializations: (fields[6] as List).cast<String>(),
      rating: fields[7] as double,
      reviewCount: fields[8] as int,
      experienceYears: fields[9] as int,
      hourlyRate: fields[10] as double,
      languages: (fields[11] as List).cast<String>(),
      isAvailable: fields[12] as bool,
      nextAvailable: fields[13] as DateTime?,
      socialLinks: (fields[14] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, MentorModel obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.company)
      ..writeByte(4)
      ..write(obj.avatarUrl)
      ..writeByte(5)
      ..write(obj.bio)
      ..writeByte(6)
      ..write(obj.specializations)
      ..writeByte(7)
      ..write(obj.rating)
      ..writeByte(8)
      ..write(obj.reviewCount)
      ..writeByte(9)
      ..write(obj.experienceYears)
      ..writeByte(10)
      ..write(obj.hourlyRate)
      ..writeByte(11)
      ..write(obj.languages)
      ..writeByte(12)
      ..write(obj.isAvailable)
      ..writeByte(13)
      ..write(obj.nextAvailable)
      ..writeByte(14)
      ..write(obj.socialLinks);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MentorModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MentorSessionAdapter extends TypeAdapter<MentorSession> {
  @override
  final int typeId = 14;

  @override
  MentorSession read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MentorSession(
      id: fields[0] as String,
      mentorId: fields[1] as String,
      studentId: fields[2] as String,
      title: fields[3] as String,
      description: fields[4] as String,
      scheduledAt: fields[5] as DateTime,
      durationMinutes: fields[6] as int,
      price: fields[7] as double,
      status: fields[8] as SessionStatus,
      createdAt: fields[9] as DateTime,
      updatedAt: fields[10] as DateTime,
      meetingLink: fields[11] as String?,
      notes: fields[12] as String?,
      metadata: (fields[13] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, MentorSession obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.mentorId)
      ..writeByte(2)
      ..write(obj.studentId)
      ..writeByte(3)
      ..write(obj.title)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.scheduledAt)
      ..writeByte(6)
      ..write(obj.durationMinutes)
      ..writeByte(7)
      ..write(obj.price)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.updatedAt)
      ..writeByte(11)
      ..write(obj.meetingLink)
      ..writeByte(12)
      ..write(obj.notes)
      ..writeByte(13)
      ..write(obj.metadata);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MentorSessionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MentorChatMessageAdapter extends TypeAdapter<MentorChatMessage> {
  @override
  final int typeId = 14;

  @override
  MentorChatMessage read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MentorChatMessage(
      id: fields[0] as String,
      sessionId: fields[1] as String,
      senderId: fields[2] as String,
      content: fields[3] as String,
      sentAt: fields[4] as DateTime,
      type: fields[5] as MessageType,
      attachments: (fields[6] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, MentorChatMessage obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.sessionId)
      ..writeByte(2)
      ..write(obj.senderId)
      ..writeByte(3)
      ..write(obj.content)
      ..writeByte(4)
      ..write(obj.sentAt)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.attachments);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MentorChatMessageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MessageTypeAdapter extends TypeAdapter<MessageType> {
  @override
  final int typeId = 15;

  @override
  MessageType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return MessageType.text;
      case 1:
        return MessageType.image;
      case 2:
        return MessageType.file;
      case 3:
        return MessageType.voice;
      default:
        return MessageType.text;
    }
  }

  @override
  void write(BinaryWriter writer, MessageType obj) {
    switch (obj) {
      case MessageType.text:
        writer.writeByte(0);
        break;
      case MessageType.image:
        writer.writeByte(1);
        break;
      case MessageType.file:
        writer.writeByte(2);
        break;
      case MessageType.voice:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MessageTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SessionStatusAdapter extends TypeAdapter<SessionStatus> {
  @override
  final int typeId = 16;

  @override
  SessionStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SessionStatus.scheduled;
      case 1:
        return SessionStatus.inProgress;
      case 2:
        return SessionStatus.completed;
      case 3:
        return SessionStatus.cancelled;
      case 4:
        return SessionStatus.noShow;
      default:
        return SessionStatus.scheduled;
    }
  }

  @override
  void write(BinaryWriter writer, SessionStatus obj) {
    switch (obj) {
      case SessionStatus.scheduled:
        writer.writeByte(0);
        break;
      case SessionStatus.inProgress:
        writer.writeByte(1);
        break;
      case SessionStatus.completed:
        writer.writeByte(2);
        break;
      case SessionStatus.cancelled:
        writer.writeByte(3);
        break;
      case SessionStatus.noShow:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
