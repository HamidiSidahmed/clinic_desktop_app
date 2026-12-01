import 'dart:io';
import 'package:fellous_clinic/app/pdf/arret_de_travail_pdf.dart';
import 'package:fellous_clinic/app/pdf/bonne_sante.dart';
import 'package:fellous_clinic/app/pdf/certificat_medical.dart';
import 'package:fellous_clinic/app/pdf/general_certificat.dart';
import 'package:fellous_clinic/app/pdf/phtysio.dart';
import 'package:fellous_clinic/app/pdf/request_certificat.dart';
import 'package:fellous_clinic/app/pdf/visuelle_certificat.dart';
import 'package:fellous_clinic/models/certificates%20types/certificat_model.dart';
import 'package:fellous_clinic/repositories/certificat/certificat_crud.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/non_saved/arret_de_travail.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class CertificatController extends GetxController {
  TextEditingController bonneSanteText = TextEditingController();
  TextEditingController reportText = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController dosage = TextEditingController();
  TextEditingController duree = TextEditingController();
  TextEditingController right = TextEditingController();
  TextEditingController left = TextEditingController();
  TextEditingController request = TextEditingController();

  List medicinsList = [];
  String selectedInfoData = "";
  DateTime selectedInfoDate = DateTime.now();
  String selectedInfoType = "";
  List selectedInfoMedecins = [];
  late Box<CertificatModel> certificatBox;
  List<CertificatModel> certificatAtPatient = [];

  List<Map<String, dynamic>> certificatAtPatientMap = [{}];
  Future createCertificat(CertificatModel certificat) async {
    CertificatCrud().saveCertificat(certificat, certificatBox);
    update();
  }

  Future createMedicalCertificat(String name, String surname, String age,
      String address, String date, String text) async {
    final CertificatMedical pdfPage = CertificatMedical(
        name: name,
        surname: surname,
        address: address,
        age: age,
        date: date,
        text: text);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);

    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          false, // Allows the user to customize settings via the print dialog
    );
  }

  Future createArretDeTravail(String name, String surname, String age,
      String address, String date, String durre, String durrePro) async {
    final ArretDeTravailPdf pdfPage = ArretDeTravailPdf(
        name: name,
        surname: surname,
        address: address,
        age: age,
        date: date,
        durre: durre,
        durrePro: durrePro);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);

    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          false, // Allows the user to customize settings via the print dialog
    );
  }

  Future createPhtysioCertificat(String name, String surname, String age,
      String address, String date) async {
    final Phtysio pdfPage = Phtysio(
      name: name,
      surname: surname,
      address: address,
      age: age,
      date: date,
    );
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          false, // Allows the user to customize settings via the print dialog
    );
  }

  Future createGeneralCertificat(String name, String surname, String age,
      String address, String date, List medecins) async {
    final GeneralCertificat pdfPage = GeneralCertificat(
        name: name,
        surname: surname,
        address: address,
        age: age,
        date: date,
        medecins: medecins);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          true, // Allows the user to customize settings via the print dialog
    );
  }

  Future createBonneSanteCertificat(String name, String surname, String age,
      String date, String text, String address) async {
    final BonneSanteCertificat pdfPage = BonneSanteCertificat(
        name: name,
        surname: surname,
        age: age,
        date: date,
        text: text,
        address: address);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');

    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          true, // Allows the user to customize settings via the print dialog
    );
  }

  Future createRquestCertificat(String name, String surname, String address,
      String age, String date, String text) async {
    final RequestCertificat pdfPage = RequestCertificat(
        name: name,
        surname: surname,
        address: address,
        age: age,
        date: date,
        text: text);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          true, // Allows the user to customize settings via the print dialog
    );
  }

  Future createVisuelleCertificat(String name, String surname, String address,
      String age, String date, String right, String left) async {
    final VisuelleCertificat pdfPage = VisuelleCertificat(
        name: name,
        surname: surname,
        address: address,
        age: age,
        date: date,
        right: right,
        left: left);
    final pdf = pw.Document();
    pdf.addPage(await pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Ordonnance.pdf');
    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          true, // Allows the user to customize settings via the print dialog
    );
  }

  Future getCertificatonAtPatientAfter(
      String name, String phone, int id, DateTime date) async {
    certificatAtPatient = certificatBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();

    certificatAtPatientMap = certificatAtPatient
        .where((element) =>
            element.date.year == date.year &&
            element.date.month == date.month &&
            element.date.day == date.day &&
            element.date.hour == date.hour &&
            element.date.minute == date.minute)
        .map(
          (e) => {
            "data": e.data,
            "date": e.date,
            "type": e.type,
            "list": e.medecins
          },
        )
        .toList();

    if (certificatAtPatient.isNotEmpty) {
      selectedInfoData = certificatAtPatientMap[0]["data"];
      selectedInfoDate = certificatAtPatientMap[0]["date"];
      selectedInfoType = certificatAtPatientMap[0]["type"];
      medicinsList = certificatAtPatientMap[0]["list"];
      selectedInfoMedecins = certificatAtPatientMap[0]["list"];
      if (selectedInfoType == "Visuelle") {
        List parts = selectedInfoData.split("&&");
        right.text = parts[0];
        left.text = parts[1];
      } else if (selectedInfoType == "BonneSante") {
        bonneSanteText.text = selectedInfoData;
      } else if (selectedInfoType == "Certificat") {
        reportText.text = selectedInfoData;
      } else if (selectedInfoType == "PRIESE EN CHARGE") {
        request.text = selectedInfoData;
      }
    } else {
      selectedInfoType = "";
      selectedInfoData = "";
    }
    update();
  }

  Future getCertificatonAtPatient(
      String name, String phone, int id, DateTime date) async {
    await certificatBox.close();
    certificatBox = await Hive.openBox("CertificatBox");
    certificatAtPatient = certificatBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();

    certificatAtPatientMap = certificatAtPatient
        .where((element) =>
            element.date.year == date.year &&
            element.date.month == date.month &&
            element.date.day == date.day &&
            element.date.hour == date.hour &&
            element.date.minute == date.minute)
        .map(
          (e) => {
            "data": e.data,
            "date": e.date,
            "type": e.type,
            "list": e.medecins
          },
        )
        .toList();

    if (certificatAtPatient.isNotEmpty) {
      selectedInfoData = certificatAtPatientMap[0]["data"];
      selectedInfoDate = certificatAtPatientMap[0]["date"];
      selectedInfoType = certificatAtPatientMap[0]["type"];
      medicinsList = certificatAtPatientMap[0]["list"];
      selectedInfoMedecins = certificatAtPatientMap[0]["list"];
      if (selectedInfoType == "Visuelle") {
        List parts = selectedInfoData.split("&&");
        right.text = parts[0];
        left.text = parts[1];
      } else if (selectedInfoType == "BonneSante") {
        bonneSanteText.text = selectedInfoData;
      } else if (selectedInfoType == "Certificat") {
        reportText.text = selectedInfoData;
      } else if (selectedInfoType == "PriseEnCharge") {
        request.text = selectedInfoData;
      }
    } else {
      selectedInfoType = "";
      selectedInfoData = "";
    }
    update();
  }

  Future deleteCertificates(int id, String name, String phone) async {
    for (int i = certificatBox.length - 1; i >= 0; i--) {
      if (certificatBox.getAt(i)!.id == id &&
          certificatBox.getAt(i)!.name == name &&
          certificatBox.getAt(i)!.phone == phone) {
        await certificatBox.deleteAt(i);
      }
    }

    update();
  }

  Future updateCertifcates(int id, String name, String phone,
      CertificatModel certificat, DateTime date) async {
    for (var i = certificatBox.length - 1; i >= 0; i--) {
      if (certificatBox.getAt(i)!.id == id &&
          certificatBox.getAt(i)!.name == name &&
          certificatBox.getAt(i)!.phone == phone &&
          certificatBox.getAt(i)!.date.year == date.year &&
          certificatBox.getAt(i)!.date.month == date.month &&
          certificatBox.getAt(i)!.date.day == date.day &&
          certificatBox.getAt(i)!.date.hour == date.hour &&
          certificatBox.getAt(i)!.date.minute == date.minute) {
        await certificatBox.putAt(i, certificat);
      }
    }
    certificatAtPatient = certificatBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();
    update();
  }

  Future updateCertificatForPatient(int id, String name, String phone,
      String newName, String newPhone) async {
    for (var i = certificatBox.length - 1; i >= 0; i--) {
      if (certificatBox.getAt(i)!.id == id &&
          certificatBox.getAt(i)!.name == name &&
          certificatBox.getAt(i)!.phone == phone) {
        certificatBox.putAt(
            i,
            CertificatModel(
                medecins: certificatBox.getAt(i)!.medecins,
                data: certificatBox.getAt(i)!.data,
                type: certificatBox.getAt(i)!.type,
                date: certificatBox.getAt(i)!.date,
                name: newName,
                phone: newPhone,
                id: certificatBox.getAt(i)!.id));
      }
    }
  }

  Future deleteCertificatAtDate(
      int id, String name, String phone, DateTime date) async {
    for (var i = certificatBox.length - 1; i >= 0; i--) {
      if (certificatBox.getAt(i)!.id == id &&
          certificatBox.getAt(i)!.name == name &&
          certificatBox.getAt(i)!.phone == phone &&
          certificatBox.getAt(i)!.date.year == date.year &&
          certificatBox.getAt(i)!.date.month == date.month &&
          certificatBox.getAt(i)!.date.day == date.day &&
          certificatBox.getAt(i)!.date.hour == date.hour &&
          certificatBox.getAt(i)!.date.minute == date.minute) {
        await certificatBox.deleteAt(i);
      }
    }

    update();
  }

  Future removeCertificatAtDate(
      int id, String name, String phone, DateTime date) async {
    for (var i = certificatBox.length - 1; i >= 0; i--) {
      if (certificatBox.getAt(i)!.id == id &&
          certificatBox.getAt(i)!.name == name &&
          certificatBox.getAt(i)!.phone == phone &&
          certificatBox.getAt(i)!.date.year == date.year &&
          certificatBox.getAt(i)!.date.month == date.month &&
          certificatBox.getAt(i)!.date.day == date.day &&
          certificatBox.getAt(i)!.date.hour == date.hour &&
          certificatBox.getAt(i)!.date.minute == date.minute) {
        await certificatBox.deleteAt(i);
      }
    }

    update();
  }

  @override
  void onInit() async {
    certificatBox = await Hive.openBox("CertificatBox");

    super.onInit();
  }

  void addMedicinToList(var value) {
    medicinsList.add(value);
    update();
  }

  void removeMidecinFromList(int index) {
    medicinsList.removeAt(index);
    update();
  }

  void clearFields() {
    bonneSanteText.clear();
    name.clear();
    dosage.clear();
    duree.clear();
    reportText.clear();
    right.clear();
    left.clear();
    medicinsList.clear();
    request.clear();
  }
}
