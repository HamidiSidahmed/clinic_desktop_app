import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BonneSante extends GetView<CertificatController> {
  const BonneSante({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 600.r,
      height: 325.r,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 35.r,
            ),
            Text(
              "CERTIFICAT DE BONNE SANTE",
              style: TextStyle(
                fontSize: 15.sp,
                color: mainColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: 35.r,
            ),
            SizedBox(
              width: 600.r,
              child: Text(
                  "    Je soussigné , Dr.FELLOUS avoir examiné ce jour le Nommé",
                  style: TextStyle(fontSize: 14.sp)),
            ),
            SizedBox(
              width: 600.r,
              child: SizedBox(
                child: TextField(
                  cursorOpacityAnimates: true,
                  cursorColor: mainColor,
                  scrollPhysics: const NeverScrollableScrollPhysics(),
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: mainColor,
                      fontWeight: FontWeight.w600),
                  decoration: const InputDecoration(border: InputBorder.none),
                  controller: controller.bonneSanteText,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                ),
              ),
            ),
            SizedBox(
                width: 600.r,
                child: Text(
                    "et certifié que son état de santé est indemne de toute affection cliniquement décelable",
                    style: TextStyle(fontSize: 14.sp))),
          ],
        ),
      ),
    );
  }
}
