import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Choises extends GetView<BilanController> {
  final String title;
  final bool checked;
  final int index;
  const Choises(
      {super.key,
      required this.title,
      required this.checked,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 350.w,
        child: CheckboxListTile(
          activeColor: mainColor,
          side: const BorderSide(width: 1),
          value: checked,
          onChanged: (value) {
            controller.updateChoise(index);
          },
          title: Text(
            title,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
        ));
  }
}
