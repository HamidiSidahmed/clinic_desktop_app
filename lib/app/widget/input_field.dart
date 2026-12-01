import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InputField extends StatelessWidget {
  final double width;
  final double height;
  final Widget widget;
  final String title;
  final TextEditingController controller;
  final bool readOnly;
  const InputField(
      {super.key,
      required this.readOnly,
      required this.title,
      required this.width,
      required this.height,
      required this.widget,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
              color: mainColor, fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
        SizedBox(
          height: 10.r,
        ),
        SizedBox(
          width: width.r,
          height: height.r,
          child: TextField(
            readOnly: readOnly,
            controller: controller,
            cursorColor: mainColor,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(bottom: 0, left: 10),
              suffixIcon: widget,
              
              enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
              focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
              border: OutlineInputBorder(
                  borderSide: const BorderSide(color: mainColor, width: 1.3),
                  borderRadius: BorderRadius.circular(10.r)),
            ),
          ),
        ),
      ],
    );
  }
}
