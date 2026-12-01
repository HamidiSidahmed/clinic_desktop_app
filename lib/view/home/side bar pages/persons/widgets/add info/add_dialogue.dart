import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/app/widget/input_field.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddDialogue extends GetView<PersonController> {
  const AddDialogue({super.key});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    BilanController bilanController = Get.find();
    CertificatController certificatController = Get.find();
    return Builder(builder: (context) {
      return Container(
        width: 725.r,
        height: 600.r,
        decoration: BoxDecoration(
            color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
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
                      width: 225.r,
                      height:
                          ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                  1.555555
                              ? 55.r
                              : 50.r,
                      child: TextField(
                        controller: controller.name,
                        cursorColor: mainColor,
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          contentPadding:
                              const EdgeInsets.only(bottom: 0, left: 10),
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
                      width: 225.r,
                      height:
                          ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                                  1.555555
                              ? 55.r
                              : 50.r,
                      child: TextField(
                        controller: controller.surname,
                        cursorColor: mainColor,
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          contentPadding:
                              const EdgeInsets.only(bottom: 0, left: 10),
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
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 30.r,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InputField(
                  readOnly: false,
                  controller: controller.phone,
                  title: "Télephone",
                  width: 225,
                  height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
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
                  width: 225,
                  height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                          1.555555
                      ? 55
                      : 50,
                  widget: Container(
                    padding: EdgeInsets.all(12.r),
                    child: InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        onTap: () {
                          showDatePicker(
                                  initialDatePickerMode: DatePickerMode.year,
                                  initialEntryMode: DatePickerEntryMode.input,
                                  context: context,
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(3000))
                              .then(
                            (value) {
                              if (value != null) {
                                controller.birthDate = value;
                                controller.date.text =
                                    DateFormat("dd/MM/yyyy").format(value);
                              }
                            },
                          );
                        },
                        child: Image.asset("assets/icons/pick date.png")),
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
              width: 480,
              height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                      1.555555
                  ? 55
                  : 50,
              widget: Container(
                padding: EdgeInsets.all(12.r),
                child: Image.asset("assets/icons/Location.png"),
              ),
            ),
            SizedBox(
              height: 75.r,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () {
                    Navigator.pop(context);
                    controller.clearField();
                    consultationController.report.clear();
                    consultationController.choises.fillRange(
                        0, consultationController.choises.length, false);
                    bilanController.clearFields();
                    certificatController.clearFields();
                  },
                  child: Container(
                    height:
                        ScreenUtil().screenWidth / ScreenUtil().screenHeight >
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
                        "Annuler",
                        style: TextStyle(
                            color: mainColor,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 20.r,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () {
                    certificatController.bonneSanteText.text =
                        "${controller.name.text} ${controller.surname.text} agé de : ${DateTime.now().year - controller.birthDate.year} ans";
                    if (controller.isAdding == true) {
                      controller.updateCurrentPage(1);
                    } else {
                      controller.updateCurrentPage(2);
                    }
                  },
                  child: Container(
                    height:
                        ScreenUtil().screenWidth / ScreenUtil().screenHeight >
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
                SizedBox(
                  width: 110.r,
                )
              ],
            )
          ],
        ),
      );
    });
  }
}
