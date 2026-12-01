import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BilanOthersDilaog extends GetView<PersonController> {
  const BilanOthersDilaog({super.key});

  @override
  Widget build(BuildContext context) {
    BilanController bilanController = Get.find();
    return Container(
      width: 900.r,
      height: 600.r,
      decoration: BoxDecoration(
          color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
      child: Column(children: [
        SizedBox(
          width: 900.r,
          height: 50.r,
        ),
        Center(
          child: Text(
            "BILAN BIOLOGIQUE",
            style: TextStyle(
                color: mainColor, fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 30.r,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Autre",
              style: TextStyle(
                  color: mainColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 10.r,
            ),
            Container(
              width: 700.r,
              height: 250.r,
              padding: EdgeInsets.only(left: 10.r, right: 10.r),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  border: Border.all(color: mainColor)),
              child: TextField(
                controller: bilanController.others,
                cursorColor: Colors.black,
                style: TextStyle(fontSize: 14.sp),
                maxLines: null,
                keyboardType: TextInputType.multiline,
                cursorOpacityAnimates: true,
                scrollPhysics: const NeverScrollableScrollPhysics(),
                decoration: const InputDecoration(border: InputBorder.none),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 65.r,
        ),
        Container(
          margin: EdgeInsets.only(right: 100.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                onTap: () {
                  controller.updateCurrentPage(2);
                },
                child: Container(
                  height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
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
                      "Précedent",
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
                overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                onTap: () {
                  controller.updateCurrentPage(4);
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
                  ),
                  child: Center(
                    child: Text(
                      "Suivant",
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
        )
      ]),
    );
  }
}
