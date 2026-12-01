import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:hive/hive.dart';

class PatientCrud {
  Future savePatient(PatientModel patient, Box<PatientModel> box) async {
    box.put("${patient.id}${patient.name}${patient.surname}${patient.phone}",
        patient);
  }

  Future getPatientAtIndex(
      Box<PatientModel> box, PatientModel patient, int index) async {
    return box.getAt(index);
  }

  Future updatePatientAtIndex(
      Box<PatientModel> box, index, PatientModel patient) async {
    box.putAt(index, patient);
  }

  Future deletePatientAtIndex(Box<PatientModel> box, index) async {
    box.deleteAt(index);
  }
}
