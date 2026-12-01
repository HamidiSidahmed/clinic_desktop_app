import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Phtysio extends StatelessWidget {
  const Phtysio({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 225.r,
      width: 550.r,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 30.r,
          ),
          Text(
            "CERTIFICAT MEDICAL DE PHTYSIO",
            style: TextStyle(
              fontSize: 15.sp,
              color: mainColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: 35.r,
          ),
          Text(
              "Je soussigné , Dr.FELLOUS Certifie que le (la) sus nommé (e) est indemne de toute AFFECTION TUBERCULEUSE",
              style: TextStyle(fontSize: 14.sp, height: 2))
        ],
      ),
    );
  }
}
