// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SleepModelAdapter extends TypeAdapter<SleepModel> {
  @override
  final int typeId = 6;

  @override
  SleepModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SleepModel(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      bedTime: fields[2] as DateTime,
      wakeUpTime: fields[3] as DateTime,
      sleepDurationMinutes: fields[4] as int,
      sleepQualityRating: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SleepModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.bedTime)
      ..writeByte(3)
      ..write(obj.wakeUpTime)
      ..writeByte(4)
      ..write(obj.sleepDurationMinutes)
      ..writeByte(5)
      ..write(obj.sleepQualityRating);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SleepModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
