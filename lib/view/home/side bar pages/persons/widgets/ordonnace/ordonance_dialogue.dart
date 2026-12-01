import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/bonne_sante.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/general.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/ordonnace/types/phtysio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrdonanceDialogue extends GetView<PersonController> {
  const OrdonanceDialogue({super.key});

  @override
  Widget build(BuildContext context) {
  
    CertificatController certificatController = Get.find();
    return GetBuilder<PersonController>(
      builder: (controller) => AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: controller.currentOrdonnance.runtimeType == BonneSante
            ? 850.r
            : controller.currentOrdonnance.runtimeType == Phtysio
                ? 850.r
                : controller.currentOrdonnance.runtimeType == Ordonnance
                    ? 1000.r
                    : 900.r,
        height: controller.currentOrdonnance.runtimeType == BonneSante
            ? 600.r
            : controller.currentOrdonnance.runtimeType == Phtysio
                ? 500.r
                : controller.currentOrdonnance.runtimeType == Ordonnance
                    ? 1000.r
                    : 650.r,
        decoration: BoxDecoration(
            color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 700.r,
                height: 30.r,
              ),
              Center(
                child: SizedBox(
                  // child: Row(
                  //   mainAxisAlignment: MainAxisAlignment.start,
                  //   children: [
                  child: Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Container(
                      margin: EdgeInsetsDirectional.only(start: 20.r),
                      child: InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        onTap: () {
                          controller.updateCurrentPage(0);
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close_outlined,
                          color: Colors.red,
                          size: 40.r,
                        ),
                      ),
                    ),
                  ),

                  //     // SizedBox(
                  //     //     child: PopupMenuButton(
                  //     //   color: lightGrey,
                  //     //   onSelected: (value) {
                  //     //     controller.updateType(value);
                  //     //   },
                  //     //   offset: Offset(125.r, 0),
                  //     //   itemBuilder: (context) => [
                  //     //     PopupMenuItem(
                  //     //       value: "BONNE SANTE",
                  //     //       child: Text(
                  //     //         "BONNE SANTE",
                  //     //         style: TextStyle(fontSize: 12.sp),
                  //     //       ),
                  //     //     ),
                  //     //     PopupMenuItem(
                  //     //       value: "PHTYSIO",
                  //     //       child: Text(
                  //     //         "PHTYSIO",
                  //     //         style: TextStyle(fontSize: 12.sp),
                  //     //       ),
                  //     //     ),
                  //     //     PopupMenuItem(
                  //     //       value: "MEDICAL",
                  //     //       child: Text(
                  //     //         "MEDICAL",
                  //     //         style: TextStyle(fontSize: 12.sp),
                  //     //       ),
                  //     //     ),
                  //     //     PopupMenuItem(
                  //     //       value: "ORDONNANCE",
                  //     //       child: Text(
                  //     //         "ORDONNANCE",
                  //     //         style: TextStyle(fontSize: 12.sp),
                  //     //       ),
                  //     //     ),
                  //     //     PopupMenuItem(
                  //     //       value: "VISUELLE",
                  //     //       child: Text(
                  //     //         "VISUELLE",
                  //     //         style: TextStyle(fontSize: 12.sp),
                  //     //       ),
                  //     //     )
                  //     //   ],
                  //     //   icon: Icon(
                  //     //     Icons.arrow_drop_down_rounded,
                  //     //     size: 40.r,
                  //     //   ),
                  //     // ))
                  //   ],
                  // ),
                ),
              ),
              controller.currentOrdonnance,
              SizedBox(
                height: 50.r,
              ),
              SizedBox(
                width: 550.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        certificatController.createGeneralCertificat(
                            controller.name.text,
                            controller.surname.text,
                            "${DateTime.now().year - controller.birthDate.year}",
                            controller.address.text,
                            DateFormat("dd/MM/yyyy").format(DateTime.now()),
                            certificatController.medicinsList);
                        // if (controller.isAdding == false)
                        //controller.updateCurrentPage(0);
                      },
                      child: Container(
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                        width: 140.r,
                        decoration: BoxDecoration(
                            color: lightGrey,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(color: mainColor, width: 1.3)),
                        child: Center(
                          child: Text(
                            "Imprimer",
                            style: TextStyle(
                                color: mainColor,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        controller.updateCurrentPage(1);
                      },
                      child: Container(
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                        width: 140.r,
                        decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(color: mainColor, width: 1.3)),
                        child: Center(
                          child: Text(
                            "Consultation",
                            style: TextStyle(
                                color: lightGrey,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        controller.updateCurrentPage(2);
                      },
                      child: Container(
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                        width: 140.r,
                        decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(width: 1.3)),
                        child: Center(
                          child: Text(
                            "Bilan",
                            style: TextStyle(
                                color: lightGrey,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () async {
                        controller.updateCurrentPage(5);
                      },
                      child: Container(
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 60.r
                            : 55.r,
                        width: 140.r,
                        decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Center(
                          child: Text(
                            "Valider",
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
        ),
      ),
    );
  }
}
