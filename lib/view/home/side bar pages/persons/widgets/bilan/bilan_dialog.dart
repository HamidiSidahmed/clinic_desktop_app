import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/bilan/bilan_controller.dart';
import 'package:fellous_clinic/controller/patient/person_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar%20pages/persons/widgets/bilan/utils/choises.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BilanDialog extends StatelessWidget {
  const BilanDialog({super.key});

  @override
  Widget build(BuildContext context) {
    PersonController personController = Get.find();
    BilanController bilanController = Get.find();
    return Container(
      width: 1000.r,
      height: 1000.r,
      decoration: BoxDecoration(
          color: lightGrey, borderRadius: BorderRadius.circular(25.r)),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            SizedBox(
              width: 1000.r,
              height: 30.r,
            ),
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Container(
                margin: EdgeInsetsDirectional.only(start: 20.r),
                child: InkWell(
                  mouseCursor: SystemMouseCursors.click,
                  onTap: () {
                    personController.updateCurrentPage(0);
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.close_outlined,
                    color: Colors.red,
                    size: 40.r,
                  ),
                ),
              ),
            ),
            Center(
              child: Text(
                "BILAN BIOLOGIQUE",
                style: TextStyle(
                    color: mainColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 20.r,
                ),
                GetBuilder<BilanController>(
                  builder: (controller) => SizedBox(
                    width: 1000.r,
                    height: 700.r,
                    child: GridView(
                      padding: EdgeInsets.only(
                          left: 20.r, right: 20.r, bottom: 20.r),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisExtent: 60.r,
                      ),
                      children: [
                        Choises(
                          index: 0,
                          checked: bilanController.choises[0],
                          title: "NFS",
                        ),
                        Choises(
                          index: 1,
                          checked: bilanController.choises[1],
                          title: "Groupage sanguin",
                        ),
                        Choises(
                          index: 2,
                          checked: bilanController.choises[2],
                          title: "INR",
                        ),
                        Choises(
                          index: 3,
                          checked: bilanController.choises[3],
                          title: "TP-TCK",
                        ),
                        Choises(
                          index: 4,
                          checked: bilanController.choises[4],
                          title: "Taux de fibrinogene",
                        ),
                        Choises(
                          index: 5,
                          checked: bilanController.choises[5],
                          title: "VS",
                        ),
                        Choises(
                          index: 6,
                          checked: bilanController.choises[6],
                          title: "Glycémie a jeun",
                        ),
                        Choises(
                          index: 7,
                          checked: bilanController.choises[7],
                          title: "Glycémie post-prondiale",
                        ),
                        Choises(
                          index: 8,
                          checked: bilanController.choises[8],
                          title: "HbA",
                        ),
                        Choises(
                          index: 9,
                          checked: bilanController.choises[9],
                          title: "Cholestérol total",
                        ),
                        Choises(
                          index: 10,
                          checked: bilanController.choises[10],
                          title: "HDLc",
                        ),
                        Choises(
                          index: 11,
                          checked: bilanController.choises[11],
                          title: "LDLc",
                        ),
                        Choises(
                          index: 12,
                          checked: bilanController.choises[12],
                          title: "Triglycérides",
                        ),
                        Choises(
                          index: 13,
                          checked: bilanController.choises[13],
                          title: "ASAT-ALAT",
                        ),
                        Choises(
                          index: 14,
                          checked: bilanController.choises[14],
                          title: "Phosphatases alcalines",
                        ),
                        Choises(
                          index: 15,
                          checked: bilanController.choises[15],
                          title: "Gamma GT",
                        ),
                        Choises(
                          index: 16,
                          checked: bilanController.choises[16],
                          title: "Bilirubine totale",
                        ),
                        Choises(
                          index: 17,
                          checked: bilanController.choises[17],
                          title: "Bilirubine direct",
                        ),
                        Choises(
                          index: 18,
                          checked: bilanController.choises[18],
                          title: "Bilirubine indirect",
                        ),
                        Choises(
                          index: 19,
                          checked: bilanController.choises[19],
                          title: "Fer sérique",
                        ),
                        Choises(
                          index: 20,
                          checked: bilanController.choises[20],
                          title: "Férittinémie",
                        ),
                        Choises(
                          index: 21,
                          checked: bilanController.choises[21],
                          title: "Calcémie",
                        ),
                        Choises(
                          index: 22,
                          checked: bilanController.choises[22],
                          title: "Phosphorémie",
                        ),
                        Choises(
                          index: 23,
                          checked: bilanController.choises[23],
                          title: "Magnésium sérique",
                        ),
                        Choises(
                          index: 24,
                          checked: bilanController.choises[24],
                          title: "Vitamine D",
                        ),
                        Choises(
                          index: 25,
                          checked: bilanController.choises[25],
                          title: "Vitamine B12",
                        ),
                        Choises(
                          index: 26,
                          checked: bilanController.choises[26],
                          title: "Vitamine B9",
                        ),
                        Choises(
                          index: 27,
                          checked: bilanController.choises[27],
                          title: "Créatine phosphokinase",
                        ),
                        Choises(
                          index: 28,
                          checked: bilanController.choises[28],
                          title: "Troponine",
                        ),
                        Choises(
                          index: 29,
                          checked: bilanController.choises[29],
                          title: "NT-proBNP",
                        ),
                        Choises(
                          index: 30,
                          checked: bilanController.choises[30],
                          title: "CRP",
                        ),
                        Choises(
                          index: 31,
                          checked: bilanController.choises[31],
                          title: "Albumine",
                        ),
                        Choises(
                          index: 32,
                          checked: bilanController.choises[32],
                          title: "lonogramme sanguin",
                        ),
                        Choises(
                          index: 33,
                          checked: bilanController.choises[33],
                          title: "TSH",
                        ),
                        Choises(
                          index: 34,
                          checked: bilanController.choises[34],
                          title: "FT3-FT4",
                        ),
                        Choises(
                          index: 35,
                          checked: bilanController.choises[35],
                          title: "Anti-TPO",
                        ),
                        Choises(
                          index: 36,
                          checked: bilanController.choises[36],
                          title: "Anti-TG",
                        ),
                        Choises(
                          index: 37,
                          checked: bilanController.choises[37],
                          title: "Créatininémie",
                        ),
                        Choises(
                          index: 38,
                          checked: bilanController.choises[38],
                          title: "Urée sanguine",
                        ),
                        Choises(
                          index: 39,
                          checked: bilanController.choises[39],
                          title: "Taux d'acide urique sanguin",
                        ),
                        Choises(
                          index: 40,
                          checked: bilanController.choises[40],
                          title: "ACR",
                        ),
                        Choises(
                          index: 41,
                          checked: bilanController.choises[41],
                          title: "Protéinurie des 24h",
                        ),
                        Choises(
                          index: 42,
                          checked: bilanController.choises[42],
                          title: "DFG",
                        ),
                        Choises(
                          index: 43,
                          checked: bilanController.choises[43],
                          title: "ACR",
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 70.r,
                ),
                SizedBox(
                  width: 625.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onTap: () {
                          //   if (personController.isAdding == true) {
                          //   personController.updateCurrentPage(1);
                          bilanController.createBilan(
                              personController.name.text,
                              personController.surname.text,
                              DateFormat("dd/MM/yyyy").format(DateTime.now()),
                              "${DateTime.now().year - personController.birthDate.year}",
                              bilanController.others.text,
                              bilanController.choises);
                        },
                        child: Container(
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 60.r
                              : 55.r,
                          width: 140.r,
                          decoration: BoxDecoration(
                              color: lightGrey,
                              borderRadius: BorderRadius.circular(15.r),
                              border: Border.all(color: mainColor, width: 1.3)),
                          child: Center(
                            child: Text(
                              "Imprimer",
                              style: TextStyle(
                                  color: mainColor,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onTap: () {
                          personController.updateCurrentPage(1);
                        },
                        child: Container(
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 60.r
                              : 55.r,
                          width: 140.r,
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Center(
                            child: Text(
                              "Consultation",
                              style: TextStyle(
                                  color: lightGrey,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onTap: () {
                          personController.updateCurrentPage(4);
                        },
                        child: Container(
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 60.r
                              : 55.r,
                          width: 140.r,
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Center(
                            child: Text(
                              "Ordonnance",
                              style: TextStyle(
                                  color: lightGrey,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        mouseCursor: SystemMouseCursors.click,
                        overlayColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        onTap: () {
                          personController.updateCurrentPage(5);
                        },
                        child: Container(
                          height: ScreenUtil().screenWidth /
                                      ScreenUtil().screenHeight >
                                  1.555555
                              ? 60.r
                              : 55.r,
                          width: 140.r,
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Center(
                            child: Text(
                              "Valider",
                              style: TextStyle(
                                  color: lightGrey,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
