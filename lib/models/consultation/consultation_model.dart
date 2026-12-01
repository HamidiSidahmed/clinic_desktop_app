import 'package:hive_flutter/hive_flutter.dart';
part 'consultation_model.g.dart';

@HiveType(typeId: 2)
class ConsultationModel {
  @HiveField(0)
  List<bool> choices;

  @HiveField(1)
  String report;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  String name;

  @HiveField(4)
  String phone;

  @HiveField(5)
  int id;

  ConsultationModel({
    required this.choices,
    required this.report,
    required this.date,
    required this.name,
    required this.phone,
    required this.id,
  });
}
