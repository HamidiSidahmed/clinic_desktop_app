import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/medecins/medecins_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:get/get.dart';

class HomePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PersonController>(PersonController());
    Get.put<SideBarController>(SideBarController());
    Get.put<ConsultationController>(ConsultationController());
    Get.put<BilanController>(BilanController());
    Get.put<CertificatController>(CertificatController());
    Get.put<MedecinsController>(MedecinsController());
  }
}
