import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/app/widget/input_field.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/non_saved/arret_de_travail.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/non_saved/certificat.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/non_saved/ordonnace_no.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/non_saved/visulle_no.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PersonsPage extends GetView<PersonController> {
  const PersonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    CertificatController certificatController = Get.find();
    BilanController bilanController = Get.find();
    ConsultationController consultationController = Get.find();
    return Container(
        height: 975.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: 635.r,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Nom",
                              style: TextStyle(
                                  color: mainColor,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                            SizedBox(
                              height: 10.r,
                            ),
                            SizedBox(
                              width: 260.r,
                              height: ScreenUtil().screenWidth /
                                          ScreenUtil().screenHeight >
                                      1.555555
                                  ? 55.r
                                  : 50.r,
                              child: TextField(
                                controller: controller.name,
                                cursorColor: mainColor,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(
                                      bottom: 0, left: 10),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 30.r,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Prénom",
                              style: TextStyle(
                                  color: mainColor,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                            SizedBox(
                              height: 10.r,
                            ),
                            SizedBox(
                              width: 260.r,
                              height: ScreenUtil().screenWidth /
                                          ScreenUtil().screenHeight >
                                      1.555555
                                  ? 55.r
                                  : 50.r,
                              child: TextField(
                                controller: controller.surname,
                                cursorColor: mainColor,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(
                                      bottom: 0, left: 10),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  border: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                          color: mainColor, width: 1.3),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30.r,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InputField(
                          readOnly: false,
                          controller: controller.phone,
                          title: "Télephone",
                          width: 260,
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 55
                              : 50,
                          widget: Container(
                            padding: EdgeInsets.all(12.r),
                            child: Image.asset("assets/icons/Phone.png"),
                          ),
                        ),
                        SizedBox(
                          width: 30.r,
                        ),
                        InputField(
                          readOnly: true,
                          controller: controller.date,
                          title: "Date de Naissance",
                          width: 260,
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 55
                              : 50,
                          widget: Container(
                            padding: EdgeInsets.all(12.r),
                            child: InkWell(
                                onTap: () {
                                  showDatePicker(
                                          initialDatePickerMode:
                                              DatePickerMode.year,
                                          initialEntryMode:
                                              DatePickerEntryMode.input,
                                          context: context,
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime(3000))
                                      .then(
                                    (value) {
                                      if (value != null) {
                                        controller.birthDate = value;
                                        controller.date.text =
                                            DateFormat("dd/MM/yyyy")
                                                .format(value);
                                      }
                                    },
                                  );
                                },
                                child:
                                    Image.asset("assets/icons/pick date.png")),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 30.r,
                    ),
                    InputField(
                      readOnly: false,
                      controller: controller.address,
                      title: "Adresse",
                      width: 550,
                      height:
                          ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                  1.555555
                              ? 55
                              : 50,
                      widget: Container(
                        padding: EdgeInsets.all(12.r),
                        child: Image.asset("assets/icons/Location.png"),
                      ),
                    )
                  ]),
            ),
            Center(
              child: Container(
                width: 630.r,
                padding: EdgeInsets.only(top: 150.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Imprimer",
                      style: TextStyle(
                          color: mainColor,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 20.r,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/heart-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Bonne Santé",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                mouseCursor: SystemMouseCursors.click,
                                onTap: () {
                                  certificatController.createBonneSanteCertificat(
                                      controller.name.text,
                                      controller.surname.text,
                                      "${DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, DateTime.now().hour, DateTime.now().minute).year - controller.birthDate.year}",
                                      DateFormat("dd/MM/yyyy").format(DateTime(
                                          DateTime.now().year,
                                          DateTime.now().month,
                                          DateTime.now().day,
                                          DateTime.now().hour,
                                          DateTime.now().minute)),
                                      certificatController.bonneSanteText.text,
                                      controller.address.text);
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/icon/printer-white.png",
                                      height: 25.r,
                                      color: Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Imprimer",
                                      style: TextStyle(
                                          color: Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 25.r,
                        ),
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/lungs-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Phtysio",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                mouseCursor: SystemMouseCursors.click,
                                onTap: () {
                                  certificatController.createPhtysioCertificat(
                                      controller.name.text,
                                      controller.surname.text,
                                      "${DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, DateTime.now().hour, DateTime.now().minute).year - controller.birthDate.year}",
                                      controller.address.text,
                                      DateFormat("dd/MM/yyyy").format(DateTime(
                                          DateTime.now().year,
                                          DateTime.now().month,
                                          DateTime.now().day,
                                          DateTime.now().hour,
                                          DateTime.now().minute)));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/icon/printer-white.png",
                                      height: 25.r,
                                      color: const Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Imprimer",
                                      style: TextStyle(
                                          color: const Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 40.r,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/certificat-medical-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Médical",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                mouseCursor: SystemMouseCursors.click,
                                onTap: () {
                                  /*   certificatController.createMedicalCertificat(
                                      controller.name.text,
                                      controller.surname.text,
                                      "${DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, DateTime.now().hour, DateTime.now().minute).year - controller.birthDate.year}",
                                      controller.address.text,
                                      DateFormat("dd/MM/yyyy").format(DateTime(
                                          DateTime.now().year,
                                          DateTime.now().month,
                                          DateTime.now().day,
                                          DateTime.now().hour,
                                          DateTime.now().minute)),
                                      certificatController.reportText.text);
                                    */
                                  controller.updateType("MEDICAL");
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        backgroundColor: Colors.transparent,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: GetBuilder<PersonController>(
                                            builder: (controller) =>
                                                CertificatNo(),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.folder_open,
                                      size: 25.r,
                                      color: Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Ouvrir",
                                      style: TextStyle(
                                          color: const Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 40.r,
                          width: 25.r,
                        ),
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/arret-de-travail-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Arret de travail",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                onTap: () {
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        backgroundColor: Colors.transparent,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: GetBuilder<PersonController>(
                                            builder: (controller) =>
                                                ArretDeTravail(),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                mouseCursor: SystemMouseCursors.click,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.folder_open,
                                      size: 25.r,
                                      color: Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Ouvrir",
                                      style: TextStyle(
                                          color: const Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40.r,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/file-text-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Ordonnace",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                mouseCursor: SystemMouseCursors.click,
                                onTap: () {
                                  certificatController.medicinsList.clear();
                                  controller.updateType("ORDONNANCE");
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        backgroundColor: Colors.transparent,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: GetBuilder<PersonController>(
                                            builder: (controller) =>
                                                OrdonanceDialogueNo(),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.folder_open,
                                      size: 25.r,
                                      color: const Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Ouvrir",
                                      style: TextStyle(
                                          color: const Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 20.r,
                        ),
                        Container(
                          height: 175.r,
                          width: 300.r,
                          padding: EdgeInsets.only(
                              left: 20.r, top: 20.r, bottom: 20.r),
                          decoration: BoxDecoration(
                              color: mainColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.r))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46.r,
                                height: 46.r,
                                decoration: BoxDecoration(
                                    color:
                                        const Color(0xFF1E2A6B).withOpacity(1),
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Center(
                                  child: Image.asset(
                                    "assets/icon/visuelle-white.png",
                                    height: 35.r,
                                  ),
                                ),
                              ),
                              Text(
                                "Visuelle",
                                style: TextStyle(
                                    color: lightGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp),
                              ),
                              InkWell(
                                mouseCursor: SystemMouseCursors.click,
                                onTap: () {
                                  controller.updateType("VISUELLE");
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        backgroundColor: Colors.transparent,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: GetBuilder<PersonController>(
                                              builder: (controller) =>
                                                  VisuelleDialogueNo()),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.folder_open,
                                      size: 25.r,
                                      color: const Color(0xFFB8C0E6),
                                    ),
                                    SizedBox(
                                      width: 5.r,
                                    ),
                                    Text(
                                      "Ouvrir",
                                      style: TextStyle(
                                          color: const Color(0xFFB9C0E6),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16.sp),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}

class CustomScrollBehavior extends ScrollBehavior {
  @override
  Widget buildScrollbar(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child; // No scrollbar
  }

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child; // No overscroll indicator
  }
}
