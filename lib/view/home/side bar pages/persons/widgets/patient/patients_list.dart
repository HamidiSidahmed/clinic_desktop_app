import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PatientsList extends GetView<PersonController> {
  final String name;
  final String phone;
  final String surname;
  final String address;
  final DateTime date;
  final String age;
  final int id;
  final int index;
  const PatientsList(
      {super.key,
      required this.name,
      required this.phone,
      required this.surname,
      required this.address,
      required this.date,
      required this.age,
      required this.id,
      required this.index});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    PersonController personController = Get.find();
    BilanController bilanController = Get.find();
    CertificatController certificatController = Get.find();
    return Container(
      decoration: BoxDecoration(
          color: lightGrey,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 4,
                offset: const Offset(0, 4))
          ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 20.w,
          ),
          SizedBox(
            width:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.5555555
                    ? 55.w
                    : 45.w,
            height: 60.w,
            child: Image.asset("assets/icons/person info.png"),
          ),
          SizedBox(
            width: 10.w,
          ),
          SizedBox(
            height: 250.r,
            width:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.5555555
                    ? 130.w
                    : 125.w,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Nom",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      name,
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 15.r,
                    ),
                    Text(
                      "Prénom",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      surname,
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 15.r,
                    ),
                    Text(
                      "Téléphone",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      phone,
                      style: TextStyle(
                          fontSize: 13.sp, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          SizedBox(
            height: 250.r,
            width:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.5555555
                    ? 130.w
                    : 120.w,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "La Naissance",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      DateFormat("dd/MM/yyyy").format(date),
                      style: TextStyle(
                          fontSize: 13.sp, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 15.r,
                    ),
                    Text(
                      "Adresse",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      address,
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: 15.r,
                    ),
                    Text(
                      "Age",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    Text(
                      "$age ans",
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(top: 20.r, bottom: 20.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GetBuilder<SideBarController>(
                  builder: (controller) => InkWell(
                    mouseCursor: SystemMouseCursors.click,
                    overlayColor:
                        const WidgetStatePropertyAll(Colors.transparent),
                    onTap: () {
                      personController.name.text = name;
                      personController.phone.text = phone;
                      personController.address.text = address;
                      personController.birthDate = date;
                      personController.surname.text = surname;
                      personController.currentId = id;
                      try {
                        controller.infoCurrent(PatientModel(
                            id: 1,
                            name: name,
                            surname: surname,
                            phone: phone,
                            address: address,
                            birthDate: date));
                        consultationController.consultationAtPatient =
                            consultationController.consultationBox.values
                                .where((element) =>
                                    element.name == name &&
                                    element.phone == phone &&
                                    element.id == id)
                                .toList();

                        if (consultationController
                            .consultationAtPatient.isNotEmpty) {
                          consultationController.sortList();

                          consultationController.getConsultaitonAtPatient(
                              name,
                              phone,
                              id,
                              consultationController
                                  .consultationAtPatient.first.date);
                        } else {
                          consultationController.choises.fillRange(
                              0, consultationController.choises.length, false);
                          consultationController.report.text = "";
                          consultationController.selectedInfoReport = "";
                          consultationController.selectedInfoDate = DateTime(
                              DateTime.now().year,
                              DateTime.now().month,
                              DateTime.now().day,
                              DateTime.now().hour,
                              DateTime.now().minute,
                              0,
                              0,
                              0);
                        }
                        bilanController.bilanAtPatient = bilanController
                            .bilanBox.values
                            .where((element) =>
                                element.name == name &&
                                element.phone == phone &&
                                element.id == id)
                            .toList();
                        if (bilanController.bilanAtPatient.isNotEmpty) {
                          bilanController.getBilanAtPatient(
                              name,
                              phone,
                              id,
                              consultationController
                                  .consultationAtPatient.first.date);
                        } else {
                          bilanController.choises.fillRange(
                              0, bilanController.choises.length, false);
                          bilanController.others.text = "";
                        }
                        certificatController.certificatAtPatient =
                            certificatController.certificatBox.values
                                .where((element) =>
                                    element.name == name &&
                                    element.phone == phone &&
                                    element.id == id)
                                .toList();
                        if (certificatController
                            .certificatAtPatient.isNotEmpty) {
                          certificatController.getCertificatonAtPatient(
                              name,
                              phone,
                              id,
                              consultationController
                                  .consultationAtPatient.first.date);
                        } else {
                          certificatController.selectedInfoType = "";
                          certificatController.selectedInfoData = "";
                        }
                      } catch (e) {
                        //
                      }

                      personController
                          .filterList(personController.listFilter.text);
                      consultationController.sortList();
                      consultationController.filterDate.clear();
                    },
                    child: Icon(
                      Icons.info,
                      color: const Color.fromARGB(255, 10, 19, 62),
                      size:
                          ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                  1.5555555
                              ? 35.r
                              : 30.r,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.r,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () async {
                    await personController.deletePersonalInfo(
                        id, name, surname, phone, address);
                    await certificatController.deleteCertificates(
                        id, name, phone);
                    await consultationController.deleteConsulations(
                        id, name, phone);
                    await bilanController.deleteBilan(id, name, phone);

                    personController.updateList();
                    personController.updateDashboardList();
                    consultationController.updateDashboardList();
                    consultationController.updateList();
                    personController
                        .filterList(personController.listFilter.text);
                    personController.dashboardListFilter =
                        TextEditingController(text: "");
                  },
                  child: Icon(
                    Icons.delete,
                    color: Colors.red[600],
                    size: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                            1.5555555
                        ? 35.r
                        : 30.r,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
