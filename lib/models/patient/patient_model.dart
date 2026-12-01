import 'package:hive_flutter/hive_flutter.dart';
part 'patient_model.g.dart';

@HiveType(typeId: 1)
class PatientModel {
  @HiveField(0)
  String name;

  @HiveField(1)
  String surname;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String address;

  @HiveField(4)
  DateTime birthDate;
  
  @HiveField(5)
  int id;

  PatientModel(
      {required this.name,
      required this.surname,
      required this.phone,
      required this.address,
      required this.birthDate,
      required this.id});
}
