import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/app/widget/input_field.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class InfoEditDialog extends GetView<PersonController> {
  const InfoEditDialog({super.key});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    SideBarController sideBarController = Get.find();
    CertificatController certificatController = Get.find();
    BilanController bilanController = Get.find();
    String name = controller.name.text;
    String surname = controller.surname.text;
    String phone = controller.phone.text;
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
                  width: 30.r,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () {
                    controller.updatePatientPersonalInfo(
                        controller.currentId,
                        name,
                        surname,
                        phone,
                        PatientModel(
                            name: controller.name.text,
                            surname: controller.surname.text,
                            phone: controller.phone.text,
                            address: controller.address.text,
                            birthDate: controller.birthDate,
                            id: controller.currentId));
                    consultationController.updateConsultationForPatient(
                        controller.currentId,
                        name,
                        phone,
                        controller.name.text,
                        controller.phone.text);
                    bilanController.updateBilanForPatient(
                        controller.currentId,
                        name,
                        phone,
                        controller.name.text,
                        controller.phone.text);
                    certificatController.updateCertificatForPatient(
                        controller.currentId,
                        name,
                        phone,
                        controller.name.text,
                        controller.phone.text);
                    sideBarController.infoCurrent(PatientModel(
                        id: controller.currentId,
                        name: controller.name.text,
                        surname: controller.surname.text,
                        phone: controller.phone.text,
                        address: controller.address.text,
                        birthDate: controller.birthDate));
                    certificatController.bonneSanteText.text =
                        "${controller.name.text}${controller.surname.text} agé de : ${DateTime.now().year - controller.birthDate.year} ans";
                    controller.dashboardListFilter.clear();
                    controller.listFilter.clear();
                    controller.updateCurrentInfoPage(1);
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
