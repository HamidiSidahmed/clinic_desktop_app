import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/persons_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ConsulList extends GetView<ConsultationController> {
  const ConsulList({super.key});

  @override
  Widget build(BuildContext context) {
    BilanController bilanController = Get.find();
    CertificatController certificatController = Get.find();
    PersonController personController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 28.h,
        ),
        SizedBox(
          width: 225.w,
          height:
              ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.555555
                  ? 50.r
                  : 40.r,
          child: TextField(
            onChanged: (value) {
              controller.filterList(
                  value,
                  personController.name.text,
                  personController.phone.text,
                  personController.currentId,
                  controller.selectedInfoDate);
            },
            controller: controller.filterDate,
            cursorColor: mainColor,
            style: TextStyle(fontSize: 14.sp),
            textAlignVertical: TextAlignVertical(y: 0.r),
            decoration: InputDecoration(
              hintText: " jour/mois/année",
              contentPadding: const EdgeInsets.only(bottom: 0, left: 10),
              suffixIcon: Container(
                padding: EdgeInsets.all(10.r),
                child: Image.asset("assets/icons/pick date.png"),
              ),
              enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
              focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
              border: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
            ),
          ),
        ),
        SizedBox(
          height: 20.r,
        ),
        Row(
          children: [
            SizedBox(
              width: 35.w,
            ),
            Text(
              "Date de Consultation",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 12.r,
        ),
        GetBuilder<ConsultationController>(
          builder: (controller) => SizedBox(
            height: 600.h,
            width: 225.w,
            child: ScrollConfiguration(
              behavior: CustomScrollBehavior(),
              child: ListView.builder(
                itemCount: controller.consultationAtPatient.length,
                itemBuilder: (context, index) => SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        (DateFormat("dd/MM/yyyy/H:mm").format(
                            controller.consultationAtPatient[index].date)),
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 25.w,
                      ),
                      Transform.scale(
                        scale: 0.9.w,
                        child: Checkbox(
                          activeColor: mainColor,
                          value: controller.consultationAtPatientMap.isEmpty
                              ? false
                              : controller.consultationAtPatientMap[0]
                                      ["date"] ==
                                  controller.consultationAtPatient[index].date,
                          onChanged: (value) {
                            controller.getConsultaitonAtPatientAfter(
                                personController.name.text,
                                personController.phone.text,
                                personController.currentId,
                                controller.consultationAtPatient[index].date);
                            bilanController.getBilanAtPatient(
                                personController.name.text,
                                personController.phone.text,
                                personController.currentId,
                                controller.consultationAtPatient[index].date);
                            certificatController.getCertificatonAtPatient(
                                personController.name.text,
                                personController.phone.text,
                                personController.currentId,
                                controller.consultationAtPatient[index].date);
                            controller.filterList(
                                controller.filterDate.text,
                                personController.name.text,
                                personController.phone.text,
                                personController.currentId,
                                controller.selectedInfoDate);
                            bilanController.update();
                            certificatController.update();
                            controller.update();
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
