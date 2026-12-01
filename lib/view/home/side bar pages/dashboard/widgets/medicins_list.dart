import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/medecins/medecins_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/persons_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MedicinsList extends GetView<MedecinsController> {
  const MedicinsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 50.r,
        ),
        SizedBox(
          width: 500.r,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 250.w,
                height: ScreenUtil().screenWidth / ScreenUtil().screenHeight >
                        1.555555
                    ? 50.r
                    : 40.r,
                child: TextField(
                  controller: controller.query,
                  onChanged: (value) {
                    controller.filterMedecinsList(value);
                    controller.filter = value;
                  },
                  cursorColor: mainColor,
                  style: TextStyle(fontSize: 13.sp),
                  textAlignVertical: TextAlignVertical(y: 0.r),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.only(bottom: 0, left: 10),
                    suffixIcon: Icon(
                      Icons.search,
                      color: mainColor,
                      size: 33.r,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: mainColor, width: 1.3),
                        borderRadius: BorderRadius.circular(10.r)),
                    focusedBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: mainColor, width: 1.3),
                        borderRadius: BorderRadius.circular(10.r)),
                    border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: mainColor, width: 1.3),
                        borderRadius: BorderRadius.circular(10.r)),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 30.r,
        ),
        SizedBox(
          width: 500.r,
          child: Row(
            children: [
              Text(
                "Médicament",
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 7.h,
        ),
        GetBuilder<MedecinsController>(
          builder: (controller) => SizedBox(
              height: 465.h,
              width: 500.r,
              child: ScrollConfiguration(
                behavior: CustomScrollBehavior(),
                child: ListView.builder(
                  itemCount: controller.medicins.length,
                  itemBuilder: (context, index) => SizedBox(
                    child: Container(
                      margin: EdgeInsets.only(top: 20.r),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 450.r,
                            child: Text(
                              controller.medicins[index].name,
                              style: TextStyle(
                                  fontSize: 12.sp, fontWeight: FontWeight.w600),
                            ),
                          ),
                          SizedBox(
                            width: 10.r,
                          ),
                          InkWell(
                            mouseCursor: SystemMouseCursors.click,
                            onTap: () {
                              controller.deleteMedecin(
                                  controller.medicins[index].name,
                                  controller.medicins[index].id);
                              controller.filterMedecinsList(controller.filter);
                            },
                            child: Transform.scale(
                              scale: 1.2.r,
                              child: SizedBox(
                                  child: Icon(
                                Icons.close,
                                size: 30.r,
                                color: Colors.red,
                              )),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              )),
        )
      ],
    );
  }
}
