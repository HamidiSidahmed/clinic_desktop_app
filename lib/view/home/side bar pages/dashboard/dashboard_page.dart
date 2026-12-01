import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/dashboard/widgets/patient_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DashboardPage extends GetView<PersonController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    BilanController bilanController = Get.find();
    CertificatController certificatController = Get.find();
    return SizedBox(
      width: 1325.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 400.w,
                height: 75,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GetBuilder<PersonController>(builder: (context) {
                      return SizedBox(
                        width: 275.r,
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 50.r
                            : 45.r,
                        child: TextField(
                          onChanged: (value) {
                            controller.filterList(value);
                          },
                          controller: controller.listFilter,
                          cursorColor: mainColor,
                          style: TextStyle(fontSize: 14.sp),
                          decoration: InputDecoration(
                            hintText: "Recherche Patient",
                            contentPadding:
                                const EdgeInsets.only(bottom: 0, left: 10),
                            suffixIcon: Icon(
                              Icons.search,
                              color: mainColor,
                              size: 28.r,
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: mainColor, width: 1.3),
                                borderRadius: BorderRadius.circular(10.r)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: mainColor, width: 1.3),
                                borderRadius: BorderRadius.circular(10.r)),
                            border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: mainColor, width: 1.3),
                                borderRadius: BorderRadius.circular(10.r)),
                          ),
                        ),
                      );
                    }),
                    InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      overlayColor:
                          const WidgetStatePropertyAll(Colors.transparent),
                      onTap: () {
                        controller.updateType("ORDONNANCE");
                        controller.currentId = controller.patientBox.length;
                        controller.isAdding = true;
                        certificatController.clearFields();
                        bilanController.clearFields();
                        consultationController.report.text = "";
                        consultationController.choises.fillRange(
                            0, consultationController.choises.length, false);

                        controller.clearField();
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
                                    child: controller.currnetDialogue,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 140.r,
                        height: ScreenUtil().screenWidth /
                                    ScreenUtil().screenHeight >
                                1.555555
                            ? 55.r
                            : 50.r,
                        decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r)),
                        child: Center(
                          child: Text(
                            "AJOUTER",
                            style: TextStyle(
                              color: lightGrey,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 90.w,
                height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                        1.555555
                    ? 150.r
                    : 125.r,
                decoration: BoxDecoration(
                    color: lightGrey,
                    borderRadius: BorderRadius.circular(25.r)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 10.r,
                    ),
                    SizedBox(
                      width: 30.r,
                      height: 30.r,
                      child: Image.asset(
                        "assets/icons/People_blue.png",
                        color: mainColor,
                      ),
                    ),
                    SizedBox(
                      height: 5.r,
                    ),
                    Text(
                      "Total patients",
                      style: TextStyle(
                          color: mainColor,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Container(
                      width: 1.sw,
                      height:
                          ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                  1.555555
                              ? 45.r
                              : 35.r,
                      decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius: BorderRadius.circular(25.r)),
                      child: Center(
                        child: GetBuilder<PersonController>(builder: (context) {
                          return Text(
                            controller.patientBox.length.toString(),
                            style: TextStyle(
                                color: lightGrey,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 800.h,
            width: 1325.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.r,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 15.r,
                    ),
                    SizedBox(
                      width: 200.w,
                      child: Text(
                        "Nom et Prénom",
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: mainColor,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(
                      width: 50.w,
                    ),
                    SizedBox(
                      width: 200.w,
                      child: Center(
                        child: Text(
                          "Télephone",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mainColor,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 50.w,
                    ),
                    SizedBox(
                      width: 200.w,
                      child: Center(
                        child: Text(
                          "Date de Naissance",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mainColor,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 50.w,
                    ),
                    SizedBox(
                      width: 200.w,
                      child: Center(
                        child: Text(
                          "Adresse",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mainColor,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 50.w,
                    ),
                    SizedBox(
                      width: 150.w,
                      child: Center(
                        child: Text(
                          "Age",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mainColor,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 50.w,
                    ),
                  ],
                ),
                SizedBox(
                  height: 30.h,
                ),
                GetBuilder<PersonController>(
                  builder: (context) => PatientList(),
                )
              ],
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
        ],
      ),
    );
  }
}
