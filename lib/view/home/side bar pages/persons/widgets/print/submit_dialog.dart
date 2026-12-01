import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/models/bilan/bilan_model.dart';
import 'package:fellous_clinic/models/certificates%20types/certificat_model.dart';
import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrintDialog extends GetView<PersonController> {
  const PrintDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final CertificatController certificatController = Get.find();
    final BilanController bilanController = Get.find();
    final ConsultationController consultationController = Get.find();
    return Container(
      width: 725.r,
      height: controller.isAdding == true ? 300.r : 450.r,
      decoration: BoxDecoration(
          color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 500.r,
            child: controller.isAdding == true
                ? Center(
                    child: Text(
                      "vos données ont été enregistrées avec succès.",
                      style: TextStyle(
                          color: const Color(0xFF3B8F1E),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold),
                    ),
                  )
                : const SizedBox(
                    width: 0,
                    height: 0,
                  ),
          ),
          SizedBox(
            height: controller.isAdding == true ? 50.r : 0,
          ),
          SizedBox(
            width: 400.r,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // InkWell(
                //   mouseCursor: SystemMouseCursors.click,
                //   onTap: () {
                //     switch (
                //         controller.currentOrdonnance.runtimeType.toString()) {
                //       case "Certificat":
                //         certificatController.createMedicalCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             controller.address.text,
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //             certificatController.reportText.text);
                //         break;
                //       case "BonneSante":
                //         certificatController.createBonneSanteCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //             certificatController.bonneSanteText.text);
                //         break;
                //       case "Phtysio":
                //         certificatController.createPhtysioCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             controller.address.text,
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()));
                //         break;
                //       case "Ordonnance":
                //         certificatController.createGeneralCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             controller.address.text,
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //             certificatController.medicinsList);
                //         break;
                //       case "PriseEnCharge":
                //         certificatController.createRquestCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             controller.address.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //             certificatController.request.text);
                //         break;
                //       case "Visuelle":
                //         certificatController.createVisuelleCertificat(
                //             controller.name.text,
                //             controller.surname.text,
                //             controller.address.text,
                //             "${DateTime.now().year - controller.birthDate.year}",
                //             DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //             certificatController.right.text,
                //             certificatController.left.text);
                //         break;
                //     }
                //   },
                //   child: Container(
                //     width: 165.r,
                //     height:
                //         ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                //                 1.555555
                //             ? 60.r
                //             : 55.r,
                //     decoration: BoxDecoration(
                //         color: mainColor,
                //         borderRadius: BorderRadius.circular(15.r)),
                //     child: Center(
                //         child: Text(
                //       "L’ordonnace",
                //       style: TextStyle(
                //           color: lightGrey,
                //           fontSize: 14.sp,
                //           fontWeight: FontWeight.w600),
                //     )),
                //   ),
                // ),

                // InkWell(
                //   mouseCursor: SystemMouseCursors.click,
                //   onTap: () {
                //     bilanController.createBilan(
                //         controller.name.text,
                //         controller.surname.text,
                //         DateFormat("dd/MM/yyyy").format(DateTime.now()),
                //         "${DateTime.now().year - controller.birthDate.year}",
                //         bilanController.others.text,
                //         bilanController.choises);
                //   },
                //   child: Container(
                //     width: 165.r,
                //     height:
                //         ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                //                 1.555555
                //             ? 60.r
                //             : 55.r,
                //     decoration: BoxDecoration(
                //         color: mainColor,
                //         borderRadius: BorderRadius.circular(15.r)),
                //     child: Center(
                //         child: Text(
                //       "Le Bilan",
                //       style: TextStyle(
                //           color: lightGrey,
                //           fontSize: 14.sp,
                //           fontWeight: FontWeight.w600),
                //     )),
                //   ),
                // )
              ],
            ),
          ),
          SizedBox(
            width: 400.r,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () {
                    controller.updateCurrentPage(4);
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
                  width: 30.r,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () async {
                    if (controller.isAdding == true) {
                      try {
                        List<PatientModel> list =
                            controller.patientBox.values.toList();
                        list.sort(
                          (a, b) => int.parse(a.id.toString())
                              .compareTo(int.parse(b.id.toString())),
                        );

                        await controller.createNewPatient(PatientModel(
                            id: controller.patientBox.isEmpty
                                ? 0
                                : list.last.id + 1,
                            name: controller.name.text,
                            surname: controller.surname.text,
                            phone: controller.phone.text,
                            address: controller.address.text,
                            birthDate: controller.birthDate));

                        list = controller.patientBox.values.toList();
                        list.sort(
                          (a, b) => int.parse(a.id.toString())
                              .compareTo(int.parse(b.id.toString())),
                        );

                        List<bool> choise = consultationController.choises;

                        await consultationController.crateNewConsultation(
                            ConsultationModel(
                                id: list.last.id,
                                choices: choise.toList(),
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

                        List<bool> choiseBilan = bilanController.choises;
                        choiseBilan.toList();
                        await bilanController.createNewBilan(BilanModel(
                            id: list.last.id,
                            choises: choiseBilan.toList(),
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
                        List medecins = certificatController.medicinsList;

                        await certificatController.createCertificat(
                          CertificatModel(
                            medecins: controller.currentOrdonnance.runtimeType
                                        .toString() ==
                                    "Ordonnance"
                                ? medecins
                                : [],
                            id: list.last.id,
                            data: controller.currentOrdonnance.runtimeType
                                        .toString() ==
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
                                        : certificatController.request.text,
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
                                0),
                          ),
                        );
                      } catch (e) {
                        //error here
                      }
                    }

                    controller.dashboardListFilter =
                        TextEditingController(text: "");
                    controller.listFilter.clear();

                    controller.updateList();
                    controller.updateDashboardList();
                    controller.clearField();
                    consultationController.updateList();
                    consultationController.updateDashboardList();
                    consultationController.report.text = "";
                    consultationController.choises.fillRange(
                        0, consultationController.choises.length, false);
                    consultationController.dashboardDateListFilter = "";
                    bilanController.clearFields();
                    certificatController.clearFields();
                    consultationController.consulationDate.sort(
                      (a, b) => a["date"].compareTo(b["date"]),
                    );
                    if (context.mounted) {
                      Navigator.pop(context);
                    }

                    controller.updateCurrentPage(0);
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
