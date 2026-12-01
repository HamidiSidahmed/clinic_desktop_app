import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/persons_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PatientList extends GetView<PersonController> {
  const PatientList({super.key});

  @override
  Widget build(BuildContext context) {
    SideBarController sideBarController = Get.find();
    ConsultationController consultationController = Get.find();
    BilanController bilanController = Get.find();
    PersonController personController = Get.find();
    CertificatController certificatController = Get.find();
    return Container(
      decoration: BoxDecoration(
          color: lightGrey,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 4,
                offset: const Offset(0, 4)),
          ]),
      height: 700.h,
      child: ScrollConfiguration(
        behavior: CustomScrollBehavior(),
        child: ListView.builder(
          padding: EdgeInsets.only(bottom: 10.r),
          itemCount: controller.patientList.length,
          itemBuilder: (context, index) => Container(
            margin: EdgeInsets.only(top: 25.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 15.r,
                ),
                SizedBox(
                  width: 200.w,
                  child: Text(
                    "${controller.patientList[index].name} ${controller.patientList[index].surname}",
                    style:
                        TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(
                  width: 50.w,
                ),
                SizedBox(
                  width: 200.w,
                  child: Center(
                    child: Text(
                      controller.patientList[index].phone,
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w600),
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
                      DateFormat("dd/MM/yyyy")
                          .format(controller.patientList[index].birthDate),
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w600),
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
                      (controller.patientList[index].address),
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w600),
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
                      "${DateTime.now().year - controller.patientList[index].birthDate.year}",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mainColor,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  onTap: () {
                    controller.currentId = controller.patientList[index].id;

                    sideBarController.infoCurrent(PatientModel(
                        id: controller.patientList[index].id,
                        name: controller.patientList[index].name,
                        surname: controller.patientList[index].surname,
                        phone: controller.patientList[index].phone,
                        address: controller.patientList[index].address,
                        birthDate: controller.patientList[index].birthDate));
                    controller.name.text = controller.patientList[index].name;
                    controller.phone.text = controller.patientList[index].phone;
                    controller.address.text =
                        controller.patientList[index].address;
                    controller.birthDate =
                        controller.patientList[index].birthDate;
                    controller.surname.text =
                        controller.patientList[index].surname;
                    controller.currentId = controller.patientList[index].id;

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
                      consultationController.getConsultaitonAtPatient(
                          controller.name.text,
                          controller.phone.text,
                          controller.currentId,
                          consultationController
                              .consultationAtPatient.first.date);
                    } else {
                      consultationController.report.text = "";
                      consultationController.selectedInfoReport = "";
                      consultationController.selectedInfoDate = DateTime(
                          DateTime.now().year,
                          DateTime.now().month,
                          DateTime.now().day,
                          DateTime.now().hour,
                          DateTime.now().minute,
                          0,
                          0,
                          0);
                    }
                    bilanController.bilanAtPatient = bilanController
                        .bilanBox.values
                        .where((element) =>
                            element.name == controller.name.text &&
                            element.phone == controller.phone.text &&
                            element.id == controller.currentId)
                        .toList();
                    if (bilanController.bilanAtPatient.isNotEmpty) {
                      bilanController.getBilanAtPatient(
                          controller.name.text,
                          controller.phone.text,
                          controller.currentId,
                          consultationController
                              .consultationAtPatient.first.date);
                    } else {
                      bilanController.others.text = "";
                      bilanController.choises
                          .fillRange(0, bilanController.choises.length, false);
                    }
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
                          consultationController
                              .consultationAtPatient.first.date);
                    } else {
                      certificatController.selectedInfoType = "";
                      certificatController.selectedInfoData = "";
                    }
                    controller.updateType("ORDONNANCE");
                  },
                  child: Container(
                    width: 90.w,
                    height: 40.r,
                    decoration: BoxDecoration(
                        color: mainColor,
                        borderRadius: BorderRadius.all(Radius.circular(10.r))),
                    child: Center(
                        child: Text(
                      "Consulter",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold),
                    )),
                  ),
                ),
                SizedBox(
                  width: 25.w,
                ),
                InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () async {
                    await personController.deletePersonalInfo(
                        controller.patientList[index].id,
                        controller.patientList[index].name,
                        controller.patientList[index].surname,
                        controller.patientList[index].phone,
                        controller.patientList[index].address);
                    await certificatController.deleteCertificates(
                        controller.patientList[index].id,
                        controller.patientList[index].name,
                        controller.patientList[index].phone);
                    await consultationController.deleteConsulations(
                        controller.patientList[index].id,
                        controller.patientList[index].name,
                        controller.patientList[index].phone);
                    await bilanController.deleteBilan(
                        controller.patientList[index].id,
                        controller.patientList[index].name,
                        controller.patientList[index].phone);

                    personController.updateList();
                    personController.updateDashboardList();
                    consultationController.updateDashboardList();
                    consultationController.updateList();
                    personController
                        .filterList(personController.listFilter.text);
                    personController.dashboardListFilter =
                        TextEditingController(text: "");
                  },
                  child: Icon(
                    Icons.delete,
                    color: Colors.red[600],
                    size: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                            1.5555555
                        ? 35.r
                        : 30.r,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
