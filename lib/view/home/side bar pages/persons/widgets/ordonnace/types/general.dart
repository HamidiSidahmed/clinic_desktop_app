import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/app/widget/input_field.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:fellous_clinic/controller/medecins/medecins_controller.dart';
import 'package:fellous_clinic/models/medecins/medecins_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Ordonnance extends GetView<CertificatController> {
  const Ordonnance({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textedit = TextEditingController();
    TextEditingController? autoCompleteCtrl;
    TextEditingValue valu = TextEditingValue();
    final MedecinsController medecinsController = Get.find();
    return SizedBox(
      height: 735.r,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 20.r,
            ),
            Text(
              "ORDONNANCE MEDICAL",
              style: TextStyle(
                fontSize: 15.sp,
                color: mainColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: 5.r,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GetBuilder<CertificatController>(
                  builder: (controller) => SizedBox(
                    height: 100.r * controller.medicinsList.length,
                    width: 800.r,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.only(bottom: 20.r),
                      itemCount: controller.medicinsList.length,
                      itemBuilder: (context, index) => Container(
                        margin: EdgeInsets.only(top: 30.r),
                        width: 800.r,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 175.r,
                              child: SingleChildScrollView(
                                child: Text(
                                  controller.medicinsList[index]["name"]!,
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 175.r,
                              child: Text(
                                controller.medicinsList[index]["dosage"]!,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            SizedBox(
                              width: 175.r,
                              child: Text(
                                controller.medicinsList[index]["duree"]!,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            InkWell(
                              mouseCursor: SystemMouseCursors.click,
                              onTap: () {
                                controller.removeMidecinFromList(index);
                              },
                              child: Align(
                                  alignment: Alignment.topCenter,
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.red,
                                    size: 40.r,
                                  )),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30.r,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: 800.r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GetBuilder<MedecinsController>(builder: (context) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Medicament",
                                style: TextStyle(
                                    color: mainColor,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 10.r,
                              ),
                              SizedBox(
                                  width: 225.r,
                                  height: 50.r,
                                  child: Autocomplete<String>(
                                    onSelected: (option) {
                                      controller.name.text = option;
                                    },
                                    fieldViewBuilder: (context,
                                        textEditingController,
                                        focusNode,
                                        onFieldSubmitted) {
                                      // in fieldViewBuilder
                                      autoCompleteCtrl = textEditingController;
                                      return TextField(
                                        onChanged: (value) {
                                          controller.name.text = value;

                                          //  textEditingController.text = value;
                                        },
                                        controller: textEditingController,
                                        focusNode: focusNode,
                                        cursorColor: mainColor,
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600),
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 10),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                                color: mainColor, width: 1.3),
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                                color: mainColor, width: 1.3),
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                          border: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                                color: mainColor, width: 1.3),
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                        ),
                                      );
                                    },
                                    optionsBuilder: (textEditingValue) {
                                      if (textEditingValue.text.isEmpty) {
                                        return const Iterable<String>.empty();
                                      }
                                      return medecinsController.medicins
                                          .where((element) => element.name
                                              .toLowerCase()
                                              .startsWith(textEditingValue.text
                                                  .toLowerCase()))
                                          .map((element) => element.name);
                                    },
                                    optionsViewBuilder:
                                        (context, onSelected, options) {
                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Material(
                                          elevation: 4.0,
                                          child: Container(
                                            width: 300.r,
                                            height: 700.h,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                              color: Colors.white,
                                            ),
                                            child: ListView.builder(
                                              padding: EdgeInsets.zero,
                                              itemCount: options.length,
                                              itemBuilder: (context, index) {
                                                final String option =
                                                    options.elementAt(index);
                                                final isHovered =
                                                    medecinsController.option ==
                                                        option; // Determine if hovered

                                                return MouseRegion(
                                                  onEnter: (_) {
                                                    medecinsController.option =
                                                        option;
                                                    medecinsController
                                                        .update(); // Set hovered option
                                                  },
                                                  onExit: (_) {
                                                    medecinsController.option =
                                                        null; // Reset hovered option
                                                    medecinsController.update();
                                                  },
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      onSelected(option);
                                                      medecinsController
                                                          .update();
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 10.0,
                                                          horizontal: 10.0),
                                                      color: isHovered
                                                          ? Colors.blue
                                                              .withValues(
                                                                  alpha: 0.2)
                                                          : Colors
                                                              .transparent, // Change background color on hover
                                                      child: Text(option,
                                                          style: TextStyle(
                                                              fontSize: 12.sp)),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )),
                            ],
                          );
                        }),
                        InputField(
                            readOnly: false,
                            controller: controller.dosage,
                            title: "Posologie",
                            width: 225,
                            height: 50,
                            widget: const SizedBox()),
                        InputField(
                            readOnly: false,
                            controller: controller.duree,
                            title: "Durée",
                            width: 225,
                            height: 50,
                            widget: PopupMenuButton(
                              color: lightGrey,
                              onSelected: (value) {
                                controller.duree.text = value;
                              },
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              icon: Icon(
                                size: 34.r,
                                Icons.arrow_drop_down_rounded,
                                color: mainColor,
                              ),
                              surfaceTintColor: lightGrey,
                              itemBuilder: (context) => const [
                                PopupMenuItem(
                                  value: "7 jours",
                                  child: Text('7 jours'),
                                ),
                                PopupMenuItem(
                                  value: "10 jours",
                                  child: Text('10 jours'),
                                ),
                                PopupMenuItem(
                                  value: "14 jours",
                                  child: Text(
                                    '14 jours',
                                  ),
                                ),
                                PopupMenuItem(
                                  value: "21 jours",
                                  child: Text('21 jours'),
                                ),
                                PopupMenuItem(
                                  value: "1 mois",
                                  child: Text('1 mois'),
                                ),
                                PopupMenuItem(
                                  value: "2 mois",
                                  child: Text('2 mois'),
                                ),
                                PopupMenuItem(
                                  value: "3 mois",
                                  child: Text('3 mois'),
                                ),
                                PopupMenuItem(
                                  value: "4 mois",
                                  child: Text('4 mois'),
                                ),
                                PopupMenuItem(
                                  value: "5 mois",
                                  child: Text('5 mois'),
                                ),
                                PopupMenuItem(
                                  value: "6 mois",
                                  child: Text('6 mois'),
                                ),
                                PopupMenuItem(
                                  value: "1 ans",
                                  child: Text('1 ans'),
                                )
                              ],
                              constraints: BoxConstraints(maxHeight: 400.h),
                            )),
                        InkWell(
                          mouseCursor: SystemMouseCursors.click,
                          onTap: () {
                            controller.addMedicinToList({
                              "name": controller.name.text,
                              "dosage": controller.dosage.text,
                              "duree": controller.duree.text
                            });
                            if (medecinsController.medicins.any(
                              (element) => element.name == controller.name.text,
                            )) {
                            } else {
                              medecinsController.addMedecin(MedecinsModel(
                                  id: medecinsController.medecinsBox.length,
                                  name: controller.name.text));
                              print("${medecinsController.medecinsBox.length}");
                              medecinsController.updateList();
                            }
                            textedit.clear();
                            autoCompleteCtrl!.clear();
                            controller.name.clear();
                            controller.dosage.clear();
                            controller.duree.clear();
                          },
                          child: SizedBox(
                            height: 75.r,
                            child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Icon(
                                  Icons.check,
                                  color: secondColor,
                                  size: 40.r,
                                )),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
