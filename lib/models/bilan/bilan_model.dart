import 'package:hive_flutter/hive_flutter.dart';
part 'bilan_model.g.dart';

@HiveType(typeId: 3)
class BilanModel {
  @HiveField(0)
  List<bool> choises;

  @HiveField(1)
  String others;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  String name;

  @HiveField(4)
  String phone;

  @HiveField(5)
  int id;
  BilanModel(
      {required this.id,
      required this.choises,
      required this.others,
      required this.date,
      required this.name,
      required this.phone});
}
