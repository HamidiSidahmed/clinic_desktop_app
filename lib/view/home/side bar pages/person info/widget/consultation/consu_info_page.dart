import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/consultation/utils/maladie_choise.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ConsuInfoPage extends StatelessWidget {
  const ConsuInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    PersonController personController = Get.find();
    ConsultationController consultationController = Get.find();
    BilanController bilanController = Get.find();
    CertificatController certificatController = Get.find();
    return Container(
      width: 1000.r,
      height: 900.r,
      decoration: BoxDecoration(
          color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20.r,
            ),
            Center(
              child: SizedBox(
                child: Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Container(
                    margin: EdgeInsetsDirectional.only(start: 20.r),
                    child: InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      onTap: () {
                        try {
                          consultationController.getConsultaitonAtPatient(
                              personController.name.text,
                              personController.phone.text,
                              personController.currentId,
                              consultationController.selectedInfoDate);
                          bilanController.getBilanAtPatient(
                              personController.name.text,
                              personController.phone.text,
                              personController.currentId,
                              consultationController.selectedInfoDate);
                          certificatController.getCertificatonAtPatient(
                              personController.name.text,
                              personController.phone.text,
                              personController.currentId,
                              consultationController.selectedInfoDate);
                        } catch (e) {
                          //
                        }
                        personController.updateCurrentPage(0);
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
              ),
            ),
            Center(
              child: Text(
                "PAGE DE CONSULATION",
                style: TextStyle(
                    color: mainColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700),
              ),
            ),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 50.r,
                  ),
                  GetBuilder<ConsultationController>(builder: (context) {
                    return SizedBox(
                      width: 800.r,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MaladieChoise(
                            title: "HTA",
                            checked: consultationController.choises[0],
                            index: 0,
                          ),
                          MaladieChoise(
                            title: "DIABETE",
                            checked: consultationController.choises[1],
                            index: 1,
                          ),
                          MaladieChoise(
                            title: "Asthme",
                            checked: consultationController.choises[2],
                            index: 2,
                          ),
                        ],
                      ),
                    );
                  }),
                  GetBuilder<ConsultationController>(builder: (context) {
                    return SizedBox(
                      width: 550.r,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MaladieChoise(
                            title: "IRC",
                            checked: consultationController.choises[3],
                            index: 3,
                          ),
                          MaladieChoise(
                            title: "Goitre",
                            checked: consultationController.choises[4],
                            index: 4,
                          ),
                          /* MaladieChoise(
                           title: "IRC",
                            checked: consultationController.choises[5],
                            index: 5,
                          ),
                          */
                        ],
                      ),
                    );
                  }),
                  SizedBox(
                    height: 30.r,
                  ),
                  Text(
                    "Consultation",
                    style: TextStyle(
                        color: mainColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 10.r,
                  ),
                  Container(
                    width: 800.r,
                    height: 350.r,
                    padding: EdgeInsets.only(left: 10.r, right: 10.r),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(color: mainColor)),
                    child: TextField(
                      style: TextStyle(fontSize: 14.sp),
                      controller: consultationController.report,
                      cursorColor: Colors.black,
                      maxLines: null,
                      keyboardType: TextInputType.multiline,
                      cursorOpacityAnimates: true,
                      scrollPhysics: const NeverScrollableScrollPhysics(),
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 75.r,
            ),
            GetBuilder<PersonController>(
              builder: (controller) => Center(
                child: SizedBox(
                  width: 800.r,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onTap: () {
                          if (consultationController.isEditing == true) {
                            personController.updateCurrentInfoPage(0);
                          } else {
                            Navigator.pop(context);
                          }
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
                            child: // consultationController.isEditing == true
                                Text(
                              "Annuler",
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
                          personController.updateCurrentInfoPage(2);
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
                        onTap: () {
                          personController.updateCurrentInfoPage(4);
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
                              "Ordonnance",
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
                          personController.updateCurrentInfoPage(5);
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
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
