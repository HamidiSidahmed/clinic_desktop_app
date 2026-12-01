import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/consultation/consultation_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/persons_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ConsuDateList extends StatelessWidget {
  const ConsuDateList({super.key});

  @override
  Widget build(BuildContext context) {
    PersonController personController = Get.find();
    ConsultationController consultationController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 28.r,
        ),
        InkWell(
          mouseCursor: SystemMouseCursors.click,
          onTap: () {},
          child: SizedBox(
            width: 225.w,
            height:
                ScreenUtil().screenWidth / ScreenUtil().screenHeight > 1.555555
                    ? 50.r
                    : 40.r,
            child: TextField(
              controller: TextEditingController(
                  text: consultationController.dashboardDateListFilter),
              onChanged: (value) {
                consultationController.filterDashboaedList(value);
                consultationController.dashboardDateListFilter = value;
              },
              cursorColor: mainColor,
              style: TextStyle(fontSize: 14.sp),
              textAlignVertical: TextAlignVertical(y: 0.r),
              decoration: InputDecoration(
                hintText: " jour/mois/année",
                contentPadding: const EdgeInsets.only(bottom: 0, left: 10),
                suffixIcon: Container(
                  padding: EdgeInsets.all(10.r),
                  child: Image.asset("assets/icons/pick date.png"),
                ),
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
        ),
        SizedBox(
          height: 20.r,
        ),
        Row(
          children: [
            SizedBox(
              width: 35.w,
            ),
            Text(
              "Date de Consultation",
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 12.r,
        ),
        GetBuilder<ConsultationController>(
          builder: (controller) => SizedBox(
            height: 600.h,
            width: 225.w,
            child: ScrollConfiguration(
              behavior: CustomScrollBehavior(),
              child: ListView.builder(
                itemCount: controller.consulationDate.length,
                itemBuilder: (context, index) => SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        controller.consulationDate[index]["date"],
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 96.w,
                      ),
                      Transform.scale(
                        scale: 0.9.w,
                        child: Checkbox(
                          activeColor: mainColor,
                          value: consultationController.consulationDate[index]
                              ["checked"],
                          onChanged: (value) {
                            consultationController.dateFilter =
                                consultationController.consulationDate[index]
                                        ["date"]
                                    .split('/');
                            List<String> parts = consultationController
                                .consulationDate[index]["date"]
                                .split('/');
                            personController.filterDashboardList(
                                parts[2],
                                parts[1].replaceFirst(RegExp(r'^0+'), ''),
                                parts[0].replaceFirst(RegExp(r'^0+'), ''),
                                consultationController.consultationList,
                                personController.dashboardListFilter.text);
                            consultationController.consulationDate[index]
                                ["checked"] = value;
                            personController.dashboardListDate =
                                consultationController.consulationDate[index]
                                    ["date"];

                            for (var i = 0;
                                i <
                                    consultationController
                                        .consulationDate.length;
                                i++) {
                              if (index != i) {
                                consultationController.consulationDate[i]
                                    ["checked"] = false;
                              }
                            }
                            if (consultationController.consulationDate.every(
                              (element) => element["checked"] == false,
                            )) {
                              personController.updateDashboardList();
                              personController.dashboardListDate = "//";
                              personController.dashboardListFilter =
                                  TextEditingController(text: "");
                              personController.update();
                            }
                            consultationController.update();
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
