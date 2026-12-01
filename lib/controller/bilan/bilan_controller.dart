import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:fellous_clinic/app/pdf/bilan_pdf.dart';
import 'package:fellous_clinic/models/bilan/bilan_model.dart';
import 'package:fellous_clinic/repositories/bilan/bilan_crud.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';

class BilanController extends GetxController {
  List<bool> choises = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
  List bilanAtPatient = [];
  List<Map<String, dynamic>> bilanAtPatientMap = [{}];
  late Box<BilanModel> bilanBox;
  TextEditingController others = TextEditingController();
  void updateChoise(int index) {
    choises[index] = !choises[index];
    update();
  }

  Future createNewBilan(BilanModel bilan) async {
    BilanCrud().saveBilan(bilan, bilanBox);
  }

  Future getBilanAtPatientAfter(
      String name, String phone, int id, DateTime date) async {
    bilanAtPatient = bilanBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();
    bilanAtPatientMap = bilanAtPatient
        .where((element) =>
            element.date.year == date.year &&
            element.date.month == date.month &&
            element.date.day == date.day &&
            element.date.hour == date.hour &&
            element.date.minute == date.minute)
        .map(
          (e) => {
            "checked": true,
            "others": e.others,
            "date": e.date,
            "choises": e.choises
          },
        )
        .toList();
    if (bilanAtPatient.isNotEmpty) {
      choises = bilanAtPatientMap[0]["choises"];
      others.text = bilanAtPatientMap[0]["others"];
    }

    update();
  }

  Future getBilanAtPatient(
      String name, String phone, int id, DateTime date) async {
    await bilanBox.close();
    bilanBox = await Hive.openBox("Bilan Box");
    bilanAtPatient = bilanBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();
    bilanAtPatientMap = bilanAtPatient
        .where((element) =>
            element.date.year == date.year &&
            element.date.month == date.month &&
            element.date.day == date.day &&
            element.date.hour == date.hour &&
            element.date.minute == date.minute)
        .map(
          (e) => {
            "checked": true,
            "others": e.others,
            "date": e.date,
            "choises": e.choises
          },
        )
        .toList();
    if (bilanAtPatient.isNotEmpty) {
      choises = bilanAtPatientMap[0]["choises"];
      others.text = bilanAtPatientMap[0]["others"];
    }

    update();
  }

  Future deleteBilan(int id, String name, String phone) async {
    for (var i = bilanBox.length - 1; i >= 0; i--) {
      if (bilanBox.getAt(i)!.id == id &&
          bilanBox.getAt(i)!.name == name &&
          bilanBox.getAt(i)!.phone == phone) {
        await bilanBox.deleteAt(i);
      }
    }
    update();
  }

  Future createBilan(String name, String surname, String date, String age,
      String others, List choises) async {
    final BilanPdf pdfPage = BilanPdf(
        name: name,
        surname: surname,
        age: age,
        choises: choises,
        date: date,
        others: others);
    final pdf = pw.Document();
    pdf.addPage(pdfPage.buildPage());
    final pdfBytes = await pdf.save();
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/Bilan.pdf');
    await file.writeAsBytes(pdfBytes);
    await Printing.layoutPdf(
      format: PdfPageFormat.a5,
      onLayout: (PdfPageFormat format) async => pdfBytes,
      usePrinterSettings:
          false, // Allows the user to customize settings via the print dialog
    );
  }

  Future updateBilan(int id, String name, String phone, BilanModel bilan,
      DateTime date) async {
    for (var i = bilanBox.length - 1; i >= 0; i--) {
      if (bilanBox.getAt(i)!.id == id &&
          bilanBox.getAt(i)!.name == name &&
          bilanBox.getAt(i)!.phone == phone &&
          bilanBox.getAt(i)!.date.year == date.year &&
          bilanBox.getAt(i)!.date.month == date.month &&
          bilanBox.getAt(i)!.date.day == date.day &&
          bilanBox.getAt(i)!.date.hour == date.hour &&
          bilanBox.getAt(i)!.date.minute == date.minute) {
        await bilanBox.putAt(i, bilan);
      }
    }
    bilanAtPatient = bilanBox.values
        .where(
          (element) =>
              element.name == name &&
              element.phone == phone &&
              element.id == id,
        )
        .toList();
    update();
  }

  Future updateBilanForPatient(int id, String name, String phone,
      String newName, String newPhone) async {
    for (var i = bilanBox.length - 1; i >= 0; i--) {
      if (bilanBox.getAt(i)!.id == id &&
          bilanBox.getAt(i)!.name == name &&
          bilanBox.getAt(i)!.phone == phone) {
        bilanBox.putAt(
            i,
            BilanModel(
                choises: bilanBox.getAt(i)!.choises,
                others: bilanBox.getAt(i)!.others,
                date: bilanBox.getAt(i)!.date,
                name: newName,
                phone: newPhone,
                id: bilanBox.getAt(i)!.id));
      }
    }
  }

  Future deleteBilanAtDate(
      int id, String name, String phone, DateTime date) async {
    for (var i = bilanBox.length - 1; i >= 0; i--) {
      if (bilanBox.getAt(i)!.id == id &&
          bilanBox.getAt(i)!.name == name &&
          bilanBox.getAt(i)!.phone == phone &&
          bilanBox.getAt(i)!.date.year == date.year &&
          bilanBox.getAt(i)!.date.month == date.month &&
          bilanBox.getAt(i)!.date.day == date.day &&
          bilanBox.getAt(i)!.date.hour == date.hour &&
          bilanBox.getAt(i)!.date.minute == date.minute) {
        await bilanBox.deleteAt(i);
      }
    }
    update();
  }

  @override
  void onInit() async {
    bilanBox = await Hive.openBox("Bilan Box");
    super.onInit();
  }

  void clearFields() {
    others.clear();
    choises.fillRange(0, choises.length, false);
    update();
  }
}
