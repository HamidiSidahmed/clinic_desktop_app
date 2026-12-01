// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medecins_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedecinsModelAdapter extends TypeAdapter<MedecinsModel> {
  @override
  final int typeId = 5;

  @override
  MedecinsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MedecinsModel(
      id: fields[0] as int,
      name: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MedecinsModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedecinsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
