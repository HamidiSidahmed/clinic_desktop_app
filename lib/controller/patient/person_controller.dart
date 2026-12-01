import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:fellous_clinic/repositories/patient/patient_crud.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/bilan/bilan_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/bilan/others_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/consultation/consu_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/edit/info_edit_dialog.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/ordonnance/ordonnace_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/print/print_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/add%20info/add_dialogue.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/bilan/bilan_dialog.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/bilan/bilan_others_dilaog.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/consultation/consu_dialogue.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/ordonance_dialogue.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/bonne_sante.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/certificat.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/general.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/phtysio.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/visuelle.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/print/submit_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class PersonController extends GetxController {
  late Box<PatientModel> patientBox;

  // *? WORK WITH DASHBOARD PAGE START

  List<PatientModel> dashboardList = [];
  TextEditingController dashboardListFilter = TextEditingController();
  String dashboardListDate = "//";
  bool isAdding = true;
  bool extendConsultation = false;
  bool exentedMedecins = false;
  void updateDashboardList() {
    dashboardList = patientBox.values.toList();
    dashboardListDate = "//";
    update();
  }

  void filterDashboardList(String year, String month, String day,
      List<ConsultationModel> list, String query) {
    if (query != "" && year != "" && month != "" && day != "") {
      dashboardList = patientBox.values.where((patient) {
        for (var element in list) {
          if (element.date.year.toString() == year &&
              element.date.month.toString() == month &&
              element.date.day.toString() == day &&
              patient.name == element.name &&
              patient.phone == patient.phone &&
              patient.id == element.id &&
              "${patient.name} ${patient.surname}"
                  .toLowerCase()
                  .startsWith(query.toLowerCase())) {
            return true;
          }
        }
        return false;
      }).toList();
    } else if (query != "" && year == "" && month == "" && day == "") {
      dashboardList = patientBox.values
          .where(
            (patient) => "${patient.name} ${patient.surname}"
                .toLowerCase()
                .startsWith(query.toLowerCase()),
          )
          .toList();
    } else if (query == "" && year == "" && month == "" && day == "") {
      dashboardList = patientBox.values.toList();
    } else {
      dashboardList = patientBox.values.where((patient) {
        for (var element in list) {
          if (element.date.year.toString() == year &&
              element.date.month.toString() == month &&
              element.date.day.toString() == day &&
              patient.name == element.name &&
              patient.id == element.id &&
              patient.phone == patient.phone) {
            return true;
          }
        }
        return false;
      }).toList();
    }
    update();
  }

  // ** WORK WITH DASHBOARD PAGE END

  // *? WORK WITH PATIENTS PAGE START

  // ! VARIABLES

  List<PatientModel> patientList = [];
  String oradonnaceType = "";
  DateTime birthDate = DateTime.now();
  TextEditingController listFilter = TextEditingController();
  int currentId = 0;
  Map<String, Widget> ordonnances = {
    "BONNE SANTE": const BonneSante(),
    "PHTYSIO": const Phtysio(),
    "MEDICAL": const Certificat(),
    "ORDONNANCE": const Ordonnance(),
    // "PRIESE EN CHARGE": const PriseEnCharge(),
    "VISUELLE": const Visuelle()
  };
  bool extendAdd = false;
  bool extendEdit = false;
  bool extendRemove = false;
  Widget currentOrdonnance = const Ordonnance();
  Widget currnetDialogue = const AddDialogue();
  Widget currnetDialogueInfoPage = const InfoEditDialog();
  int currentIndex = 0;
  List<Widget> dialoguePage = [
    const AddDialogue(),
    const ConsuDialogue(),
    const BilanDialog(),
    const BilanOthersDilaog(),
    const OrdonanceDialogue(),
    const PrintDialog(),
  ];
  List<Widget> dialogueInfoPage = [
    const InfoEditDialog(),
    const ConsuInfoPage(),
    const BilanInfoPage(),
    const OthersInfoPage(),
    const OrdonnaceInfoPage(),
    const PrintInfoPage(),
  ];
  TextEditingController name = TextEditingController();
  TextEditingController surname = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController date = TextEditingController();
  String currentType = "";
  // !FUNCTIONS

  void updateType(String type) {
    currentOrdonnance = ordonnances[type]!;

    update();
  }

  void updateCurrentPage(int i) {
    currnetDialogue = dialoguePage[i];
    update();
  }

  void updateCurrentInfoPage(int i) {
    currnetDialogueInfoPage = dialogueInfoPage[i];
    update();
  }

  Future createNewPatient(PatientModel patient) async {
    await PatientCrud().savePatient(patient, patientBox);
    updateList();
    update();
  }

  Future updatePatientPersonalInfo(int id, String name, String surname,
      String phone, PatientModel patient) async {
    int toUpdateIndex = 0;

    for (int i = patientBox.length - 1; i >= 0; i--) {
      if (patientBox.getAt(i)!.id == id &&
          patientBox.getAt(i)!.name == name &&
          patientBox.getAt(i)!.surname == surname &&
          patientBox.getAt(i)!.phone == phone) {
        toUpdateIndex = i;
      }
    }
    patientBox.putAt(toUpdateIndex, patient);
    updateList();
    updateDashboardList();
    update();
  }

  void extend(bool isExtended, bool value) {
    isExtended = value;
    update();
  }

  Future deletePersonalInfo(
    int id,
    String name,
    String surname,
    String phone,
    String address,
  ) async {
    for (int i = patientBox.length - 1; i >= 0; i--) {
      if (patientBox.getAt(i)!.name == name &&
          patientBox.getAt(i)!.surname == surname &&
          patientBox.getAt(i)!.phone == phone &&
          patientBox.getAt(i)!.address == address &&
          patientBox.getAt(i)!.id == id) {
        await patientBox.deleteAt(i);
      }
    }

    update();
  }

  void updateList() async {
    patientList = patientBox.values.toList();
    update();
  }

  void filterList(String query) {
    query.isEmpty
        ? patientList = patientBox.values.toList()
        : patientList = patientBox.values
            .toList()
            .where(
              (element) => "${element.name} ${element.surname}"
                  .toLowerCase()
                  .startsWith(query),
            )
            .toList();
    update();
  }

  void clearField() {
    name.clear();
    surname.clear();
    phone.clear();
    date.clear();
    address.clear();
    birthDate = DateTime.now();
  }

// ** WORK WITH PATIENTS PAGE END

  void initList() {}
  @override
  void onInit() async {
    patientBox = await Hive.openBox("PatientBox");
    updateList();
    updateDashboardList();

    super.onInit();
  }
}
