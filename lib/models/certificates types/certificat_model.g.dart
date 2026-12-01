// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'certificat_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CertificatModelAdapter extends TypeAdapter<CertificatModel> {
  @override
  final int typeId = 4;

  @override
  CertificatModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CertificatModel(
      id: fields[5] as int,
      data: fields[1] as String,
      type: fields[0] as String,
      name: fields[2] as String,
      phone: fields[3] as String,
      date: fields[4] as DateTime,
      medecins: (fields[6] as List).cast<dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, CertificatModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.data)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.date)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.medecins);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CertificatModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
