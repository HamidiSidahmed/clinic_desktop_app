import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:hive/hive.dart';

class ConsultationCrud {
  Future saveConsultation(
      ConsultationModel consultation, Box<ConsultationModel> box) async {
    box.put(
        "${consultation.id}${consultation.name}${consultation.phone}${consultation.date.year}${consultation.date.month}${consultation.date.day}${consultation.date.hour}${consultation.date.minute}",
        consultation);
  }

  Future updateConsultationAtIndex(
      Box<ConsultationModel> box, index, ConsultationModel consultation) async {
    box.putAt(index, consultation);
  }

  Future deletePatientAtIndex(Box<ConsultationModel> box, index) async {
    box.deleteAt(index);
  }
}
