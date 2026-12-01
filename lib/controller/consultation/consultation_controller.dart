import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:fellous_clinic/repositories/consultation/consultation_crud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';

class ConsultationController extends GetxController {
  late Box<ConsultationModel> consultationBox;

  // List choisesNames = [
  //   "HTA",
  //   "DND",
  //   "IDM",
  //   "BPCO",
  //   "AVC",
  //   "TBC",
  //   "HIV",
  //   "IRC",
  //   "SIDA",
  //   "RAA",
  //   "IC",
  //   "PA",
  //   "GAD",
  //   "MST",
  //   "VHB",
  // ];

  void updateChoices(int index, bool value) {
    choises[index] = !choises[index];
    update();
  }

  // *? DASHBOARD PAGE VARIABLES START

  List<ConsultationModel> consultationList = [];
  List consulationDate = [];
  List<String> dateFilter = ["", "", ""];
  String dashboardDateListFilter = "";
  // ** DASHBOARD PAGE VARIABLES START

  // *? CONSULATATION DIALOG VARIABLES START

  TextEditingController report = TextEditingController();
  List<bool> choises = [
    false,
    false,
    false,
    false,
    false,
    false,
  ];

  // ** CONSULATATION DIALOG VARIABLES END

  // *? PEROSN INFO PAGE FUCNTIONS START

  List<ConsultationModel> consultationAtPatient = [];
  List<Map<String, dynamic>> consultationAtPatientMap = [{}];
  List checked = [];
  DateTime selectedInfoDate = DateTime.now();
  String selectedInfoReport = "";
  bool isEditing = false;
  TextEditingController filterDate = TextEditingController();
  int currentIndex = 0;
  void toEdit(bool value) {
    isEditing = value;
    update();
  }

  void sortList() {
    consultationAtPatient.sort((a, b) => b.date.compareTo(a.date));
    update();
  }

  void filterList(
      String query, String name, String phone, int id, DateTime date) {
    if (query.isEmpty) {
      consultationAtPatient = consultationBox.values
          .where(
            (element) =>
                element.name == name &&
                element.phone == phone &&
                element.id == id,
          )
          .toList();
    } else {
      consultationAtPatient = consultationBox.values.where((element) {
        bool isNameMatch = element.name == name;
        bool isIdMatch = element.id == id;
        bool isPhoneMatch = element.phone == phone;

        // Format the date and check if it starts with the query
        String formattedDate = DateFormat("dd/MM/yyyy").format(element.date);
        bool isDateMatch = formattedDate.startsWith(query);

        // Return true if all conditions match
        return isNameMatch && isIdMatch && isPhoneMatch && isDateMatch;
      }).toList();
    }
    sortList();
    update(); // List instead of Set
  }

  Future getConsultaitonAtPatientAfter(
      String name, String phone, int id, DateTime date) async {
    consultationAtPatient = consultationBox.values
        .where((element) =>
            element.name == name && element.phone == phone && element.id == id)
        .toList();
    sortList();
    consultationAtPatientMap = consultationAtPatient
        .where(
          (element) =>
              element.date.year == date.year &&
              element.date.month == date.month &&
              element.date.day == date.day &&
              element.date.hour == date.hour &&
              element.date.minute == date.minute,
        )
        .map(
          (e) => {"report": e.report, "date": e.date, "choises": e.choices},
        )
        .toList();
    if (consultationAtPatientMap.isNotEmpty) {
      selectedInfoReport = consultationAtPatientMap[0]["report"];
      selectedInfoDate = consultationAtPatientMap[0]["date"];
      report.text = selectedInfoReport;

      choises = consultationAtPatientMap[0]["choises"];
    }
    if (consultationAtPatient.isEmpty) {
      selectedInfoReport = "";
      selectedInfoDate = DateTime(DateTime.now().year, DateTime.now().month,
          DateTime.now().hour, DateTime.now().minute, 0, 0, 0);
    }
    update();
  }

  Future getConsultaitonAtPatient(
      String name, String phone, int id, DateTime date) async {
    await consultationBox.close();
    consultationBox = await Hive.openBox("ConsultationBox");
    consultationAtPatient = consultationBox.values
        .where((element) =>
            element.name == name && element.phone == phone && element.id == id)
        .toList();
    sortList();
    consultationAtPatientMap = consultationAtPatient
        .where(
          (element) =>
              element.date.year == date.year &&
              element.date.month == date.month &&
              element.date.day == date.day &&
              element.date.hour == date.hour &&
              element.date.minute == date.minute,
        )
        .map(
          (e) => {"report": e.report, "date": e.date, "choises": e.choices},
        )
        .toList();
    if (consultationAtPatientMap.isNotEmpty) {
      selectedInfoReport = consultationAtPatientMap[0]["report"];
      selectedInfoDate = consultationAtPatientMap[0]["date"];
      report.text = selectedInfoReport;

      choises = consultationAtPatientMap[0]["choises"];
    }
    if (consultationAtPatient.isEmpty) {
      selectedInfoReport = "";
      selectedInfoDate = DateTime(DateTime.now().year, DateTime.now().month,
          DateTime.now().hour, DateTime.now().minute, 0, 0, 0);
    }
    update();
  }

  Future updateConsultationForPatient(int id, String name, String phone,
      String newName, String newPhone) async {
    for (var i = consultationBox.length - 1; i >= 0; i--) {
      if (consultationBox.getAt(i)!.id == id &&
          consultationBox.getAt(i)!.name == name &&
          consultationBox.getAt(i)!.phone == phone) {
        consultationBox.putAt(
            i,
            ConsultationModel(
                choices: consultationBox.getAt(i)!.choices,
                report: consultationBox.getAt(i)!.report,
                date: consultationBox.getAt(i)!.date,
                name: newName,
                phone: newPhone,
                id: consultationBox.getAt(i)!.id));
      }
    }
  }
// ** PEROSN INFO PAGE FUCNTIONS END

// *? DASHBOARD PAGE FUCNTIONS START

  Future<void> updateDashboardList() async {
    consulationDate = consultationBox.values
        .map((e) =>
            {"date": DateFormat("dd/MM/yyyy").format(e.date), "checked": false})
        .fold<Map<String, Map<String, dynamic>>>({}, (map, element) {
          map[element['date'] as String] = element;
          return map; // Return the updated map
        })
        .values
        .toList();
    update();
  }

  void filterDashboaedList(String query) {
    query.isEmpty
        ? consulationDate = consultationBox.values
            .map((e) => {
                  "date": DateFormat("dd/MM/yyyy").format(e.date),
                  "checked": false
                })
            .fold<Map<String, Map<String, dynamic>>>({}, (map, element) {
              map[element['date'] as String] = element;
              return map; // Return the updated map
            })
            .values
            .toList()
        : consulationDate = consultationBox.values
            .where(
              (element) => DateFormat("dd/MM/yyyy")
                  .format(element.date)
                  .startsWith(query),
            )
            .map((e) => {
                  "date": DateFormat("dd/MM/yyyy").format(e.date),
                  "checked": false
                })
            .fold<Map<String, Map<String, dynamic>>>({}, (map, element) {
              map[element['date'] as String] = element;
              return map; // Return the updated map
            })
            .values
            .toList();
    consulationDate.sort(
      (a, b) => a["date"].compareTo(b["date"]),
    );
    update();
  }
// ** PEROSN INFO PAGE FUCNTIONS END

// *? CRUD OPEARATIONS START

  Future crateNewConsultation(ConsultationModel consultation) async {
    ConsultationCrud().saveConsultation(consultation, consultationBox);
    for (var element in consultationBox.values) {
      Logger().i(
          "consulation elements ${element.name} ${element.phone} ${element.id} ");
    }
    update();
  }

  void updateList() {
    consultationList = consultationBox.values.toList();
  }

  Future<void> deleteConsulations(int id, String name, String phone) async {
    for (var i = consultationBox.length - 1; i >= 0; i--) {
      if (consultationBox.getAt(i)!.id == id &&
          consultationBox.getAt(i)!.name == name &&
          consultationBox.getAt(i)!.phone == phone) {
        Logger().e(
            "at ${consultationBox.getAt(i)!.id} ${consultationBox.getAt(i)!.name} ${consultationBox.getAt(i)!.phone}");
        consultationBox.deleteAt(i);
      }
    }
    update();
  }

  Future removeConsulationAtDate(
      int id, String name, String phone, DateTime date) async {
    for (var i = consultationBox.length - 1; i >= 0; i--) {
      if (consultationBox.getAt(i)!.id == id &&
          consultationBox.getAt(i)!.name == name &&
          consultationBox.getAt(i)!.phone == phone &&
          consultationBox.getAt(i)!.date.year == date.year &&
          consultationBox.getAt(i)!.date.month == date.month &&
          consultationBox.getAt(i)!.date.day == date.day &&
          consultationBox.getAt(i)!.date.hour == date.hour &&
          consultationBox.getAt(i)!.date.minute == date.minute) {
        await consultationBox.deleteAt(i);
      }
    }
    updateDashboardList();
    update();
  }

  Future miseConsultation(int id, String name, String phone,
      ConsultationModel consultation, DateTime date) async {
    for (var i = consultationBox.length - 1; i >= 0; i--) {
      if (consultationBox.getAt(i)!.id == id &&
          consultationBox.getAt(i)!.name == name &&
          consultationBox.getAt(i)!.phone == phone &&
          consultationBox.getAt(i)!.date.year == date.year &&
          consultationBox.getAt(i)!.date.month == date.month &&
          consultationBox.getAt(i)!.date.day == date.day &&
          consultationBox.getAt(i)!.date.hour == date.hour &&
          consultationBox.getAt(i)!.date.minute == date.minute) {
        Logger().e("indexes are $i");
        await consultationBox.putAt(i, consultation);
      }
    }
    consultationAtPatient = consultationBox.values
        .where((element) =>
            element.name == name && element.phone == phone && element.id == id)
        .toList();
    sortList();
    update();
  }
// ** CRUD OPEARATI

// ** CRUD OPEARATIONS END

  @override
  void onInit() async {
    consultationBox = await Hive.openBox("ConsultationBox");
    consultationList = consultationBox.values.toList();

    await updateDashboardList();
    super.onInit();
  }

  void clearFieldff() {
    report.clear();
    choises.fillRange(0, choises.length, false);
  }
}
