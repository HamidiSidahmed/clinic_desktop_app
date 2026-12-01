import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PriseEnCharge extends GetView<CertificatController> {
  const PriseEnCharge({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 610.r,
        height: 375.r,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 30.r,
              ),
              SizedBox(
                width: 900.r,
                child: Center(
                  child: Text(
                    "PRISE EN CHARGE",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: mainColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 35.r,
              ),
              SizedBox(
                  width: 610.r,
                  child: Text("  Chér Confrére ,",
                      style: TextStyle(fontSize: 14.sp))),
              SizedBox(
                height: 15.r,
              ),
              SizedBox(
                  width: 610.r,
                  child: Text(
                      "Permettez moi de vous confier le (la) sus nommé (e) qui presente",
                      style: TextStyle(fontSize: 14.sp))),
              SizedBox(
                width: 610.r,
                child: TextField(
                  cursorOpacityAnimates: true,
                  cursorColor: mainColor,
                  scrollPhysics: const NeverScrollableScrollPhysics(),
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: mainColor,
                      fontWeight: FontWeight.w600),
                  decoration: const InputDecoration(border: InputBorder.none),
                  controller: controller.request,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                ),
              ),
              SizedBox(
                  width: 610.r,
                  child: Text("Pour une prise en charge",
                      style: TextStyle(fontSize: 14.sp))),
            ],
          ),
        ),
      ),
    );
  }
}
