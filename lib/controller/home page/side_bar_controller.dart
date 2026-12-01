import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/dashboard/dashboard_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/preson_info_page.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/persons_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SideBarController extends GetxController {
  Widget currentPage = const DashboardPage();
  List<bool> selectedPage = [true, false];
  void changePage(int current) {
    current == 0
        ? currentPage = const DashboardPage()
        : currentPage = const PersonsPage();
    if (current == 0) {
      selectedPage[0] = true;
      selectedPage[1] = false;
    } else {
      selectedPage[0] = false;
      selectedPage[1] = true;
    }
    update();
  }

  void infoCurrent(PatientModel patient) {
    currentPage = PersonInfoPage(
      name: patient.name,
      surname: patient.surname,
      birthDate: DateFormat("dd/MM/yyyy").format(patient.birthDate),
      phone: patient.phone,
      address: patient.address,
    );
    update();
  }
}
