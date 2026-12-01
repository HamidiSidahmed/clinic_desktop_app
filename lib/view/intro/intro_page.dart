import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/view/home/home_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    ConsultationController consultationController = Get.find();
    return Scaffold(
      backgroundColor: const Color(0XFFF5F5F5),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 1.sw,
          ),
          SizedBox(
            width: 500.r,
            height: 500.r,
            child: Lottie.asset("assets/json/animation/Animation.json",
                reverse: true, fit: BoxFit.cover),
          ),
          SizedBox(
            height: 125.h,
          ),
          InkWell(
            mouseCursor: SystemMouseCursors.click,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            onTap: () {
              consultationController.consulationDate.sort(
                (a, b) => a["date"].compareTo(b["date"]),
              );

              Get.to(() => const HomePage(),
                  transition: Transition.rightToLeftWithFade);
            },
            child: Container(
              margin: EdgeInsets.only(right: 25.w),
              width: 225.r,
              height: 75.r,
              decoration: BoxDecoration(
                  color: mainColor.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(25.r)),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                      width: 10.r,
                    ),
                    Text(
                      "ENTRER",
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 19.sp,
                          color: lightGrey),
                    ),
                    SizedBox(
                      height: 30.r,
                      width: 30.r,
                      child: Image.asset(
                        "assets/icons/Forward.png",
                        color: lightGrey,
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
