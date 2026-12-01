import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/certificat/certificat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Ordonnance extends GetView<CertificatController> {
  final String type;

  const Ordonnance({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 925.w,
      
      padding: EdgeInsets.only(left: 30.r, right: 30.r, top: 0.r),
    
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
                  "Ordonnance",
                  style: TextStyle(
                      color: mainColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  type,
                  style:
                      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 25.h,
          ),
          type == "BonneSante"
              ? SizedBox(
               width: 875.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Je soussigné , Dr.FELLOUS avoir examiné ce jour le Nommé ${controller.selectedInfoData} et certifié que son état de santé est indemne de toute affection cliniquement décelable",
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
               
                    ],
                  ),
                )
              : type == "Phtysio"
                  ? SizedBox(
                     width: 875.w,
                      child: Text(
                        "Je soussigné , Dr.FELLOUS Certifie que le (la) sus nommé (e) est indemne de toute AFFECTION TUBERCULEUSE",
                        style: TextStyle(
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                    )
                  : type == "Ordonnance"
                      ? SingleChildScrollView(
                        child: SizedBox(
                            height: 300.h,
                          width: 875.w,
                            child: ListView.builder(
                              padding: EdgeInsets.only(bottom: 20.h),
                              itemCount: controller.selectedInfoMedecins.length,
                              itemBuilder: (context, index) => Container(
                                margin: EdgeInsets.only(top: 10.h),
                                child: Text(
                                  "${controller.selectedInfoMedecins[index]["name"]}  ${controller.selectedInfoMedecins[index]["dosage"]}  ${controller.selectedInfoMedecins[index]["duree"]}",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                      )
                      : type == "Visuelle"
                          ? SizedBox(
                          width: 875.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(width: 25.h),
                                  Text(
                                    "Oeil Droite = ${controller.selectedInfoData.split("&&")[0]}",
                                    style: TextStyle(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(
                                    height: 25.h,
                                  ),
                                  Text(
                                    "Oeil Gauche = ${controller.selectedInfoData.split("&&")[1]}",
                                    style: TextStyle(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            )
                          : type == "PriseEnCharge"
                              ? SizedBox(
                                width: 875.w,
                                  child: Text(
                                    "Permettez moi de vous confier le (la) sus nommé (e) qui presente ${controller.selectedInfoData} Pour une prise en charge",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                )
                              : type == "Certificat"
                                  ? SizedBox(
                                     width: 875.w,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Je soussigné , Dr.FELLOUS Certifie que le (la) sus nommé (e) présente ${controller.selectedInfoData}",
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          Text(
                                            "Nécessitant un traitement du long cours",
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          Text(
                                            "Dont certificat pour faire valoire ce que droit",
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    )
                                  : const Text("")
        ],
      ),
    );
  }
}
