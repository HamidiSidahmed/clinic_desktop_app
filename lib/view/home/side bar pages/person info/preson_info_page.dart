import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/consul_list.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/consulatation.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/person%20info/widget/ordonnance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class PersonInfoPage extends GetView<PersonController> {
  final String name;
  final String surname;
  final String birthDate;
  final String phone;
  final String address;
  const PersonInfoPage(
      {super.key,
      required this.name,
      required this.surname,
      required this.birthDate,
      required this.phone,
      required this.address});

  @override
  Widget build(BuildContext context) {
    final ConsultationController consultationController = Get.find();
    final CertificatController certificatController = Get.find();
    final BilanController bilanController = Get.find();
    return SizedBox(
      width: 1250.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10.h,
              ),
              SizedBox(
                width: 925.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Patient Informations",
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  color: mainColor,
                                  fontWeight: FontWeight.w700),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 50.w,
                          child: Text(
                            "Nom : ",
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: mainColor,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        Container(
                          width: 245.w,
                          child: Text(
                            name,
                            style: TextStyle(
                                fontSize: 15.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(
                          child: Text(
                            "Prénom : ",
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: mainColor,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        SizedBox(
                          width: 225.w,
                          child: Text(
                            surname,
                            style: TextStyle(
                                fontSize: 15.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(
                          child: Text(
                            "Date de n’aissance : ",
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: mainColor,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        SizedBox(
                          child: Text(
                            birthDate,
                            style: TextStyle(
                                fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 75.w,
                          child: Text(
                            "Adresse : ",
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: mainColor,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        SizedBox(
                          width: 220.w,
                          child: Text(
                            address,
                            style: TextStyle(
                                fontSize: 15.sp, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(
                          child: Text(
                            "Téléphone : ",
                            style: TextStyle(
                                fontSize: 15.sp,
                                color: mainColor,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        SizedBox(
                          width: 220.w,
                          child: Text(
                            phone,
                            style: TextStyle(
                                fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              Container(
                width: 925.w,
                height: 700.h,
                decoration: BoxDecoration(
                    color: lightGrey,
                    borderRadius: BorderRadius.circular(25.r),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 4,
                          offset: const Offset(0, 4)),
                    ]),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GetBuilder<ConsultationController>(
                        builder: (controller) => Consulatation(
                            date: controller.selectedInfoDate,
                            report: controller.selectedInfoReport),
                      ),
                      GetBuilder<CertificatController>(
                        builder: (controller) => Ordonnance(
                          type: controller.selectedInfoType,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "List de Consultation",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: mainColor,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                      width: 300.w,
                      height: 810.h,
                      decoration: BoxDecoration(
                          color: lightGrey,
                          borderRadius: BorderRadius.circular(25.r),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 4,
                                offset: const Offset(0, 4)),
                          ]),
                      child: GetBuilder<ConsultationController>(
                          builder: (context) {
                        return const ConsulList();
                      })),
                ],
              ),
              SizedBox(
                height: 50.h,
              ),
              SizedBox(
                width: 300.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onHover: (value) {
                          controller.extendRemove = value;
                          controller.update();
                        },
                        onTap: () {
                          try {
                            bilanController.deleteBilanAtDate(
                                controller.currentId,
                                name,
                                phone,
                                consultationController.selectedInfoDate);

                            certificatController.deleteCertificatAtDate(
                                controller.currentId,
                                name,
                                phone,
                                consultationController.selectedInfoDate);
                            consultationController.removeConsulationAtDate(
                                controller.currentId,
                                name,
                                phone,
                                consultationController.selectedInfoDate);
                            consultationController.consultationAtPatient =
                                consultationController.consultationBox.values
                                    .where((element) =>
                                        element.name == name &&
                                        element.phone == phone &&
                                        element.id == controller.currentId)
                                    .toList();

                            bilanController.bilanAtPatient = bilanController
                                .bilanBox.values
                                .where((element) =>
                                    element.name == name &&
                                    element.phone == phone &&
                                    element.id == controller.currentId)
                                .toList();

                            certificatController.certificatAtPatient =
                                certificatController.certificatBox.values
                                    .where((element) =>
                                        element.name == name &&
                                        element.phone == phone &&
                                        element.id == controller.currentId)
                                    .toList();
                            if (consultationController
                                .consultationAtPatient.isNotEmpty) {
                              consultationController.sortList();
                              consultationController
                                  .getConsultaitonAtPatientAfter(
                                      name,
                                      phone,
                                      controller.currentId,
                                      consultationController
                                          .consultationAtPatient.first.date);
                            } else {
                              consultationController.selectedInfoReport = "";
                              consultationController.choises.fillRange(0,
                                  consultationController.choises.length, false);
                            }
                            if (bilanController.bilanAtPatient.isNotEmpty &&
                                consultationController
                                    .consultationAtPatient.isNotEmpty) {
                              bilanController.getBilanAtPatientAfter(
                                  name,
                                  phone,
                                  controller.currentId,
                                  consultationController
                                      .consultationAtPatient.first.date);
                            } else {
                              bilanController.choises.fillRange(
                                  0, bilanController.choises.length, false);
                            }

                            if (certificatController
                                    .certificatAtPatient.isNotEmpty &&
                                consultationController
                                    .consultationAtPatient.isNotEmpty) {
                              certificatController
                                  .getCertificatonAtPatientAfter(
                                      name,
                                      phone,
                                      controller.currentId,
                                      consultationController
                                          .consultationAtPatient.first.date);
                            } else {
                              certificatController.selectedInfoType = "";
                              certificatController.selectedInfoData = "";
                            }
                          } catch (e) {
                            Logger().e(e);
                          }
                          consultationController.dashboardDateListFilter = "";
                          controller.dashboardListFilter =
                              TextEditingController(text: "");
                          consultationController.updateList();
                          consultationController.updateDashboardList();
                          controller.updateList();
                          controller.updateDashboardList();
                          consultationController.filterList(
                              consultationController.filterDate.text,
                              controller.name.text,
                              controller.phone.text,
                              controller.currentId,
                              consultationController.selectedInfoDate);
                          controller.filterList(controller.listFilter.text);
                        },
                        child: GetBuilder<PersonController>(builder: (context) {
                          return AnimatedContainer(
                            padding: EdgeInsets.all(17.r),
                            duration: const Duration(milliseconds: 200),
                            width:
                                controller.extendRemove == false ? 65.r : 150.r,
                            height: 65.r,
                            decoration: BoxDecoration(
                                color: Colors.red[700],
                                borderRadius: BorderRadius.circular(150.r)),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.delete,
                                    size: 32.r,
                                    color: lightGrey,
                                  ),
                                  controller.extendRemove == false
                                      ? const Text("")
                                      : Text(
                                          "Supprimer",
                                          style: TextStyle(
                                              color: lightGrey,
                                              fontSize: 17.r,
                                              fontWeight: FontWeight.w600),
                                        )
                                ],
                              ),
                            ),
                          );
                        })),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      onHover: (value) {
                        controller.extendEdit = value;
                        controller.update();
                      },
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        certificatController.clearFields();
                        consultationController.report.clear();

                        controller.updateCurrentInfoPage(0);
                        controller.name.text = name;
                        controller.surname.text = surname;
                        controller.phone.text = phone;
                        controller.date.text = birthDate;

                        consultationController.consultationAtPatient =
                            consultationController.consultationBox.values
                                .where((element) =>
                                    element.name == name &&
                                    element.phone == phone &&
                                    element.id == controller.currentId)
                                .toList();
                        try {
                          consultationController.getConsultaitonAtPatient(
                              name,
                              phone,
                              controller.currentId,
                              consultationController.selectedInfoDate);
                          bilanController.getBilanAtPatient(
                              name,
                              phone,
                              controller.currentId,
                              consultationController.selectedInfoDate);
                          certificatController.getCertificatonAtPatient(
                              name,
                              phone,
                              controller.currentId,
                              consultationController.selectedInfoDate);
                        } catch (e) {
                          //
                        }
                        if (certificatController
                            .certificatAtPatient.isNotEmpty) {}
                        consultationController.filterDate.text = "";
                        controller.updateType("ORDONNANCE");
                        consultationController.toEdit(true);
                        showDialog(
                          barrierDismissible: false,
                          context: context,
                          builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.transparent,
                              child: Align(
                                alignment: Alignment.center,
                                child: GetBuilder<PersonController>(
                                  builder: (controller) => AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    transitionBuilder: (child, animation) {
                                      final slideAnimation = Tween<Offset>(
                                        begin: const Offset(
                                            1, 0), // Slide in from the right
                                        end: Offset
                                            .zero, // To its normal position
                                      ).animate(animation);
                                      return SlideTransition(
                                        position: slideAnimation,
                                        child: FadeTransition(
                                          opacity:
                                              animation, // Add fade transition
                                          child: child,
                                        ),
                                      );
                                    },
                                    child: controller.currnetDialogueInfoPage,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: GetBuilder<PersonController>(builder: (context) {
                        return AnimatedContainer(
                          padding: EdgeInsets.all(17.r),
                          duration: const Duration(milliseconds: 200),
                          width: controller.extendEdit == false ? 65.r : 135.r,
                          height: 65.r,
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius: BorderRadius.circular(150.r)),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.edit_document,
                                  size: 30.r,
                                  color: lightGrey,
                                ),
                                controller.extendEdit == false
                                    ? const Text("")
                                    : Text(
                                        " Modifier",
                                        style: TextStyle(
                                            color: lightGrey,
                                            fontSize: 17.r,
                                            fontWeight: FontWeight.w600),
                                      )
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      onHover: (value) {
                        controller.extendAdd = value;
                        controller.update();
                      },
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        controller.name.text = name;
                        controller.phone.text = phone;
                        controller.date.text = birthDate;
                        controller.updateCurrentInfoPage(1);
                        consultationController.report.text = "";
                        consultationController.choises.fillRange(
                            0, consultationController.choises.length, false);
                        bilanController.clearFields();
                        certificatController.clearFields();
                        certificatController.bonneSanteText = TextEditingController(
                            text:
                                "${controller.name.text} ${controller.surname.text} agé de ${DateTime.now().year - controller.birthDate.year} ans");
                        consultationController.toEdit(false);
                        showDialog(
                          barrierDismissible: false,
                          context: context,
                          builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.transparent,
                              child: Align(
                                alignment: Alignment.center,
                                child: GetBuilder<PersonController>(
                                  builder: (controller) => AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    transitionBuilder: (child, animation) {
                                      final slideAnimation = Tween<Offset>(
                                        begin: const Offset(
                                            1, 0), // Slide in from the right
                                        end: Offset
                                            .zero, // To its normal position
                                      ).animate(animation);
                                      return SlideTransition(
                                        position: slideAnimation,
                                        child: FadeTransition(
                                          opacity:
                                              animation, // Add fade transition
                                          child: child,
                                        ),
                                      );
                                    },
                                    child: controller.currnetDialogueInfoPage,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: GetBuilder<PersonController>(builder: (context) {
                        return AnimatedContainer(
                          padding: EdgeInsets.all(17.r),
                          duration: const Duration(milliseconds: 200),
                          width: controller.extendAdd == false ? 65.r : 130.r,
                          height: 65.r,
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius: BorderRadius.circular(150.r)),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.note_add_rounded,
                                  size: 32.r,
                                  color: lightGrey,
                                ),
                                controller.extendAdd == false
                                    ? const Text("")
                                    : Text(
                                        " Ajouter",
                                        style: TextStyle(
                                            color: lightGrey,
                                            fontSize: 17.r,
                                            fontWeight: FontWeight.w600),
                                      )
                              ],
                            ),
                          ),
                        );
                      }),
                    )
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
