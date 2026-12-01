import 'package:fellous_clinic/models/certificates%20types/certificat_model.dart';
import 'package:hive/hive.dart';

class CertificatCrud {
  Future saveCertificat(
      CertificatModel certificat, Box<CertificatModel> box) async {
    box.put(
        "${certificat.id}${certificat.name}${certificat.phone}${certificat.date.year}${certificat.date.month}${certificat.date.day}${certificat.date.hour}${certificat.date.minute}",
        certificat);
  }

  Future updateCertificatAtIndex(
      Box<CertificatModel> box, index, CertificatModel certificat) async {
    box.putAt(index, certificat);
  }

  Future deleteCertificatAtIndex(Box<CertificatModel> box, index) async {
    box.deleteAt(index);
  }
}
