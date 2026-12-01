import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchBare extends StatelessWidget {
  final int width;
  final int height;
  final Widget widget;
  final ValueChanged<String> function;

  const SearchBare({
    super.key,
    required this.width,
    required this.height,
    required this.widget,
    required this.function,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: TextField(
        onChanged: (value) => function(value),
        cursorColor: mainColor,
        style: TextStyle(fontSize: 14.sp),
        textAlignVertical: TextAlignVertical(y: 0.r),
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
    );
  }
}
