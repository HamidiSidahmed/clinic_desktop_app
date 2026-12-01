import 'package:hive_flutter/hive_flutter.dart';
part 'certificat_model.g.dart';

@HiveType(typeId: 4)
class CertificatModel {
  @HiveField(0)
  String type;

  @HiveField(1)
  String data;

  @HiveField(2)
  String name;

  @HiveField(3)
  String phone;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  int id;

  @HiveField(6)
  List medecins;
  CertificatModel(
      {required this.id,
      required this.data,
      required this.type,
      required this.name,
      required this.phone,
      required this.date,
      required this.medecins});
}
