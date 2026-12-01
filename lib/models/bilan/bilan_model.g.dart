// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bilan_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BilanModelAdapter extends TypeAdapter<BilanModel> {
  @override
  final int typeId = 3;

  @override
  BilanModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BilanModel(
      id: fields[5] as int,
      choises: (fields[0] as List).cast<bool>(),
      others: fields[1] as String,
      date: fields[2] as DateTime,
      name: fields[3] as String,
      phone: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BilanModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.choises)
      ..writeByte(1)
      ..write(obj.others)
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
      other is BilanModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
