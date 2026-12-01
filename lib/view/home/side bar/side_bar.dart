import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:fellous_clinic/controller/medecins/medecins_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SideBar extends GetView<SideBarController> {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    PersonController personController = Get.find();
    MedecinsController medecinsController = Get.find();
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 58.w),
      height: 100.h,
      width: 1.sw,
      color: mainColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.555555
                    ? 75.r
                    : 50.r,
            height:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.555555
                    ? 75.r
                    : 50.r,
            child: Image.asset("assets/icons/doctor.png"),
          ),
          SizedBox(
            height: 20.h,
            width: 50.w,
          ),
          InkWell(
              mouseCursor: SystemMouseCursors.click,
              onTap: () {
                medecinsController.query.clear();
                medecinsController.updateList();
                consultationController.consulationDate.sort(
                  (a, b) => a["date"].compareTo(b["date"]),
                );
                controller.changePage(0);
              },
              child: GetBuilder<SideBarController>(
                builder: (controller) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 150.r,
                    height: 70.r,
                    decoration: BoxDecoration(
                        color: controller.selectedPage[0] == true
                            ? secondColor.withValues(alpha: 0.35)
                            : mainColor,
                        borderRadius: BorderRadius.circular(25.r)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Center(
                          child: SizedBox(
                            width: 40.r,
                            height: 40.r,
                            child: Image.asset(
                              "assets/icons/Home.png",
                            ),
                          ),
                        ),
                        Text(
                          "Patients",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        )
                      ],
                    )),
              )),
          SizedBox(
            height: 7.h,
            width: 50.w,
          ),
          InkWell(
              mouseCursor: SystemMouseCursors.click,
              onTap: () {
                personController.clearField();
                medecinsController.query.clear();
                medecinsController.updateList();
                consultationController.consulationDate.sort(
                  (a, b) => a["date"].compareTo(b["date"]),
                );
                controller.changePage(1);
              },
              child: GetBuilder<SideBarController>(
                builder: (controller) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 175.r,
                    height: 70.r,
                    decoration: BoxDecoration(
                        color: controller.selectedPage[1] == true
                            ? secondColor.withValues(alpha: 0.35)
                            : mainColor,
                        borderRadius: BorderRadius.circular(25.r)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Center(
                          child: SizedBox(
                            width: 40.r,
                            height: 40.r,
                            child: Image.asset(
                              "assets/icons/People.png",
                            ),
                          ),
                        ),
                        Text(
                          "Ordonnance",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        )
                      ],
                    )),
              )),
        ],
      ),
    );
  }
}
