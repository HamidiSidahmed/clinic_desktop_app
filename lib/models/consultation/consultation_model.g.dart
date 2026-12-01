// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consultation_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ConsultationModelAdapter extends TypeAdapter<ConsultationModel> {
  @override
  final int typeId = 2;

  @override
  ConsultationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ConsultationModel(
      choices: (fields[0] as List).cast<bool>(),
      report: fields[1] as String,
      date: fields[2] as DateTime,
      name: fields[3] as String,
      phone: fields[4] as String,
      id: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, ConsultationModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.choices)
      ..writeByte(1)
      ..write(obj.report)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConsultationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
