import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Visuelle extends GetView<CertificatController> {
  const Visuelle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 550.r,
      height: 355.r,
      child: Column(
        children: [
          SizedBox(
            height: 30.r,
          ),
          Text(
            "ACUITE VISUELLE",
            style: TextStyle(
              fontSize: 15.sp,
              color: mainColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: 50.r,
          ),
          Row(
            children: [
              Text(
                "Oeil Droit = ",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(
                width: 300.r,
                child: TextField(
                  controller: controller.right,
                  cursorColor: mainColor,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.only(bottom: 0.h)),
                  style:
                      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          Row(
            children: [
              Text(
                "Oeil Gauche = ",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(
                width: 300.r,
                child: TextField(
                  controller: controller.left,
                  cursorColor: mainColor,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.only(bottom: 0.h)),
                  style:
                      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          /*  Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  controller.createVisuelleCertificat(
                      personController.name.text,
                      personController.surname.text,
                      personController.address.text,
                      "${DateTime.now().year - personController.birthDate.year}",
                      DateFormat("dd/MM/yyyy").format(DateTime.now()),
                      controller.right.text,
                      controller.left.text);
                },
                child: Container(
                  height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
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
                      "Imprimer",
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
        */
        ],
      ),
    );
  }
}
