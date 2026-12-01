import 'package:hive_flutter/hive_flutter.dart';
part 'medecins_model.g.dart';

@HiveType(typeId: 5)
class MedecinsModel {
  @HiveField(0)
  int id;
  @HiveField(1)
  String name;

  MedecinsModel({required this.id, required this.name});
}
