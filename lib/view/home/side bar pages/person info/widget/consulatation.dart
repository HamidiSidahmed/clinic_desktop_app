import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Consulatation extends GetView<ConsultationController> {
  final DateTime date;
  final String report;
  const Consulatation({super.key, required this.date, required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 925.w,
   
      padding: EdgeInsets.only(left: 30.r, right: 30.r),
 
      child: Column(
        children: [
          SizedBox(
            height: 25.h,
          ),
          SizedBox(
         
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "  Consultation",
                  style: TextStyle(
                      color: mainColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  DateFormat("dd/MM/yyyy/H:mm").format(date),
                  style:
                      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 25.h,
          ),
          SizedBox(
              width: 875.w,
            child: Text(
              report,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
          )
        ],
      ),
    );
  }
}
