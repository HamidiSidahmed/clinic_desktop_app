import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MaladieChoise extends StatelessWidget {
  final String title;
  final bool checked;
  final int index;
  const MaladieChoise(
      {super.key,
      required this.title,
      required this.checked,
      required this.index});

  @override
  Widget build(BuildContext context) {
    ConsultationController controller = Get.find();
    return SizedBox(
        width: 250.r,
        child: CheckboxListTile(
          activeColor: mainColor,
          side: const BorderSide(width: 1),
          value: checked,
          onChanged: (value) {
            controller.updateChoices(index, value!);
          },
          title: Text(
            title,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
        ));
  }
}
