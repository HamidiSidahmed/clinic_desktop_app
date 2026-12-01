import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/models/bilan/bilan_model.dart';
import 'package:fellous_clinic/models/certificates%20types/certificat_model.dart';
import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PrintInfoPage extends GetView<PersonController> {
  const PrintInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    CertificatController certificatController = Get.find();
    BilanController bilanController = Get.find();
    ConsultationController consultationController = Get.find();
    return Container(
      width: 725.r,
      height: 350.r,
      decoration: BoxDecoration(
          color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
              width: 575.r,
              child: GetBuilder<ConsultationController>(
                builder: (controller) =>
                    consultationController.isEditing == false
                        ? Center(
                            child: Text(
                              "vos données ont été enregistrées avec succès.",
                              style: TextStyle(
                                  color: const Color(0xFF3B8F1E),
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        : Center(
                            child: Text(
                              "vos données ont été Modifier avec succès.",
                              style: TextStyle(
                                  color: const Color(0xFF3B8F1E),
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
              )),
          SizedBox(
            height: 50.r,
          ),
          SizedBox(
            height: 50.r,
          ),
          SizedBox(
            width: 400.r,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () {
                    controller.updateCurrentInfoPage(4);
                  },
                  child: Container(
                    height:
                        ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                    width: 165.r,
                    decoration: BoxDecoration(
                        color: lightGrey,
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(color: mainColor, width: 1.3)),
                    child: Center(
                      child: Text(
                        "Précédent",
                        style: TextStyle(
                            color: mainColor,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 50.r,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () async {
                    if (consultationController.isEditing == false) {
                      consultationController.filterDate.text = "";

                      try {
                        List<bool> choise = consultationController.choises;
                        await consultationController.crateNewConsultation(
                            ConsultationModel(
                                id: controller.currentId,
                                choices: [
                                  choise[0],
                                  choise[1],
                                  choise[2],
                                  choise[3],
                                  choise[4],
                                  choise[5]
                                ],
                                report: consultationController.report.text,
                                date: DateTime(
                                    DateTime.now().year,
                                    DateTime.now().month,
                                    DateTime.now().day,
                                    DateTime.now().hour,
                                    DateTime.now().minute,
                                    0,
                                    0,
                                    0),
                                name: controller.name.text,
                                phone: controller.phone.text));

                        List<bool> choisesBilan = bilanController.choises;
                        await bilanController.createNewBilan(BilanModel(
                            id: controller.currentId,
                            choises: [
                              choisesBilan[0],
                              choisesBilan[1],
                              choisesBilan[2],
                              choisesBilan[3],
                              choisesBilan[4],
                              choisesBilan[5],
                              choisesBilan[6],
                              choisesBilan[7],
                              choisesBilan[8],
                              choisesBilan[9],
                              choisesBilan[10],
                              choisesBilan[11],
                              choisesBilan[12],
                              choisesBilan[13],
                              choisesBilan[14],
                              choisesBilan[15],
                              choisesBilan[16],
                              choisesBilan[17],
                              choisesBilan[18],
                              choisesBilan[19],
                              choisesBilan[20],
                              choisesBilan[21],
                              choisesBilan[22],
                              choisesBilan[23],
                              choisesBilan[24],
                              choisesBilan[25],
                              choisesBilan[26],
                              choisesBilan[27],
                              choisesBilan[28],
                              choisesBilan[29],
                              choisesBilan[30],
                              choisesBilan[31],
                              choisesBilan[32],
                              choisesBilan[33],
                              choisesBilan[34],
                              choisesBilan[35],
                              choisesBilan[36],
                              choisesBilan[37],
                            ],
                            others: bilanController.others.text,
                            date: DateTime(
                                DateTime.now().year,
                                DateTime.now().month,
                                DateTime.now().day,
                                DateTime.now().hour,
                                DateTime.now().minute,
                                0,
                                0,
                                0),
                            name: controller.name.text,
                            phone: controller.phone.text));
                        await certificatController.createCertificat(
                          CertificatModel(
                              medecins: controller.currentOrdonnance.runtimeType
                                          .toString() ==
                                      "Ordonnance"
                                  ? certificatController.medicinsList.toList()
                                  : [],
                              id: controller.currentId,
                              data: controller.currentOrdonnance.runtimeType.toString() ==
                                      "BonneSante"
                                  ? certificatController.bonneSanteText.text
                                  : controller.currentOrdonnance.runtimeType
                                              .toString() ==
                                          "Certificat"
                                      ? certificatController.reportText.text
                                      : controller.currentOrdonnance.runtimeType
                                                  .toString() ==
                                              "Visuelle"
                                          ? "${certificatController.right.text}&&${certificatController.left.text}"
                                          : controller.currentOrdonnance
                                                      .runtimeType
                                                      .toString() ==
                                                  "PriseEnCharge"
                                              ? certificatController
                                                  .request.text
                                              : "",
                              type: controller.currentOrdonnance.runtimeType
                                  .toString(),
                              name: controller.name.text,
                              phone: controller.phone.text,
                              date: DateTime(
                                  DateTime.now().year,
                                  DateTime.now().month,
                                  DateTime.now().day,
                                  DateTime.now().hour,
                                  DateTime.now().minute,
                                  0,
                                  0,
                                  0)),
                        );
                        //!    ///////////////////////////////////////////////////////////////////////////////////////
                        consultationController.consultationAtPatient =
                            consultationController.consultationBox.values
                                .where((element) =>
                                    element.name == controller.name.text &&
                                    element.phone == controller.phone.text &&
                                    element.id == controller.currentId)
                                .toList();
                        consultationController.sortList();
                        await consultationController.getConsultaitonAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController
                                .consultationAtPatient.first.date);

                        //!    ///////////////////////////////////////////////////////////////////////////////////////!
                        bilanController.bilanAtPatient = bilanController
                            .bilanBox.values
                            .where((element) =>
                                element.name == controller.name.text &&
                                element.phone == controller.phone.text &&
                                element.id == controller.currentId)
                            .toList();

                        await bilanController.getBilanAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController
                                .consultationAtPatient.first.date);

                        certificatController.certificatAtPatient =
                            certificatController.certificatBox.values
                                .where((element) =>
                                    element.name == controller.name.text &&
                                    element.phone == controller.phone.text &&
                                    element.id == controller.currentId)
                                .toList();

                        await certificatController.getCertificatonAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController
                                .consultationAtPatient.first.date);
                        certificatController.selectedInfoMedecins =
                            certificatController
                                .certificatAtPatient.last.medecins;

                        certificatController.update();
                        consultationController.update();
                      } catch (e) {
                        //
                      }

                      //!    ///////////////////////////////////////////////////////////////////////////////////////!
                    } else {
                      if (consultationController
                          .consultationAtPatient.isNotEmpty) {
                        List<bool> choise = consultationController.choises;

                        try {
                          await consultationController.miseConsultation(
                              controller.currentId,
                              controller.name.text,
                              controller.phone.text,
                              ConsultationModel(
                                  choices: choise.toList(),
                                  report: consultationController.report.text,
                                  date: consultationController.selectedInfoDate,
                                  name: controller.name.text,
                                  phone: controller.phone.text,
                                  id: controller.currentId),
                              consultationController.selectedInfoDate);

                          if (bilanController.bilanAtPatient.isNotEmpty) {
                            List<bool> choisesBilan = bilanController.choises;
                            await bilanController.updateBilan(
                              controller.currentId,
                              controller.name.text,
                              controller.phone.text,
                              BilanModel(
                                  id: controller.currentId,
                                  choises: [
                                    choisesBilan[0],
                                    choisesBilan[1],
                                    choisesBilan[2],
                                    choisesBilan[3],
                                    choisesBilan[4],
                                    choisesBilan[5],
                                    choisesBilan[6],
                                    choisesBilan[7],
                                    choisesBilan[8],
                                    choisesBilan[9],
                                    choisesBilan[10],
                                    choisesBilan[11],
                                    choisesBilan[12],
                                    choisesBilan[13],
                                    choisesBilan[14],
                                    choisesBilan[15],
                                    choisesBilan[16],
                                    choisesBilan[17],
                                    choisesBilan[18],
                                    choisesBilan[19],
                                    choisesBilan[20],
                                    choisesBilan[21],
                                    choisesBilan[22],
                                    choisesBilan[23],
                                    choisesBilan[24],
                                    choisesBilan[25],
                                    choisesBilan[26],
                                    choisesBilan[27],
                                    choisesBilan[28],
                                    choisesBilan[29],
                                    choisesBilan[30],
                                    choisesBilan[31],
                                    choisesBilan[32],
                                    choisesBilan[33],
                                    choisesBilan[34],
                                    choisesBilan[35],
                                    choisesBilan[36],
                                    choisesBilan[37],
                                  ],
                                  others: bilanController.others.text,
                                  date: consultationController.selectedInfoDate,
                                  name: controller.name.text,
                                  phone: controller.phone.text),
                              consultationController.selectedInfoDate,
                            );
                          }

                          if (certificatController
                              .certificatAtPatient.isNotEmpty) {
                            List medecins = certificatController.medicinsList;
                            await certificatController.updateCertifcates(
                                controller.currentId,
                                controller.name.text,
                                controller.phone.text,
                                CertificatModel(
                                    medecins: medecins,
                                    id: controller.currentId,
                                    data: controller
                                                .currentOrdonnance.runtimeType
                                                .toString() ==
                                            "BonneSante"
                                        ? certificatController
                                            .bonneSanteText.text
                                        : controller.currentOrdonnance
                                                    .runtimeType
                                                    .toString() ==
                                                "Certificat"
                                            ? certificatController
                                                .reportText.text
                                            : controller.currentOrdonnance
                                                        .runtimeType
                                                        .toString() ==
                                                    "Visuelle"
                                                ? "${certificatController.right.text}&&${certificatController.left.text}"
                                                : certificatController
                                                    .request.text,
                                    type: controller
                                        .currentOrdonnance.runtimeType
                                        .toString(),
                                    name: controller.name.text,
                                    phone: controller.phone.text,
                                    date: consultationController
                                        .selectedInfoDate),
                                consultationController.selectedInfoDate);
                          }
                        } catch (e) {
                          //
                        }
                      }
                      ///////////////////////////////////////////////////////////////////////////////////////!
                      consultationController.consultationAtPatient =
                          consultationController.consultationBox.values
                              .where((element) =>
                                  element.name == controller.name.text &&
                                  element.phone == controller.phone.text &&
                                  element.id == controller.currentId)
                              .toList();
                      if (consultationController
                          .consultationAtPatient.isNotEmpty) {
                        consultationController.sortList();
                        await consultationController.getConsultaitonAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController.selectedInfoDate);
                      } else {
                        consultationController.selectedInfoReport = "";
                      }
/////////////////////////////////////////////////////////////////////////////////////
                      bilanController.bilanAtPatient = bilanController
                          .bilanBox.values
                          .where((element) =>
                              element.name == controller.name.text &&
                              element.phone == controller.phone.text &&
                              element.id == controller.currentId)
                          .toList();
                      if (bilanController.bilanAtPatient.isNotEmpty) {
                        await bilanController.getBilanAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController.selectedInfoDate);
                      } else {}

                      certificatController.certificatAtPatient =
                          certificatController.certificatBox.values
                              .where((element) =>
                                  element.name == controller.name.text &&
                                  element.phone == controller.phone.text &&
                                  element.id == controller.currentId)
                              .toList();
                      if (certificatController.certificatAtPatient.isNotEmpty) {
                        certificatController.getCertificatonAtPatient(
                            controller.name.text,
                            controller.phone.text,
                            controller.currentId,
                            consultationController.selectedInfoDate);
                      }
                    }

                    controller.updateList();
                    controller.updateDashboardList();
                    consultationController.choises = [
                      false,
                      false,
                      false,
                      false,
                      false,
                      false,
                    ];
                    controller.filterList(controller.listFilter.text);
                    controller.dashboardListFilter =
                        TextEditingController(text: "");
                    consultationController.updateList();
                    consultationController.report.clear();
                    consultationController.choises.fillRange(
                        0, consultationController.choises.length, false);
                    consultationController.dashboardDateListFilter = "";
                    for (var i = 0;
                        i < consultationController.consulationDate.length;
                        i++) {
                      consultationController.consulationDate[i]["checked"] =
                          false;
                    }
                    consultationController.filterDashboaedList("");
                    consultationController.consulationDate.sort(
                      (a, b) => a["date"].compareTo(b["date"]),
                    );
                    bilanController.clearFields();
                    controller.updateCurrentInfoPage(0);
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: Container(
                    height:
                        ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                    width: 165.r,
                    decoration: BoxDecoration(
                      color: mainColor,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Center(
                      child: Text(
                        "Terminé",
                        style: TextStyle(
                            color: lightGrey,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
