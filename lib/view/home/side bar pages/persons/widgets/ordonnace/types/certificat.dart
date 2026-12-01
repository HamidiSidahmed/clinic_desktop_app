import 'package:flutter/material.dart';
import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Certificat extends GetView<CertificatController> {
  const Certificat({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 375.r,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 35.r,
              ),
              Text(
                "CERTIFICAT MAEDICAL",
                style: TextStyle(
                  fontSize: 15.sp,
                  color: mainColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: 35.r,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 600.r,
                    child: Text(
                        "Je soussigné , Dr.FELLOUS Certifie que le (la) sus nommé (e) présente",
                        style: TextStyle(fontSize: 14.sp)),
                  ),
                  SizedBox(
                    width: 600.r,
                    child: TextField(
                      cursorOpacityAnimates: true,
                      cursorColor: mainColor,
                      scrollPhysics: const NeverScrollableScrollPhysics(),
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w600),
                      decoration:
                          const InputDecoration(border: InputBorder.none),
                      controller: controller.reportText,
                      maxLines: null,
                      keyboardType: TextInputType.multiline,
                    ),
                  ),
                  SizedBox(
                    width: 600.r,
                    child: Text("Nécessitant un traitement du long cours",
                        style: TextStyle(fontSize: 14.sp)),
                  ),
                  SizedBox(
                    height: 15.r,
                  ),
                  SizedBox(
                    width: 600.r,
                    child: Text(
                        "Dont certificat pour faire valoire ce que droit",
                        style: TextStyle(fontSize: 14.sp)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
