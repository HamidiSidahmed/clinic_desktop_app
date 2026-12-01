import 'dart:io';
import 'package:fellous_clinic/app/router/app_pages.dart';
import 'package:fellous_clinic/app/utils/theme.dart';
import 'package:fellous_clinic/models/bilan/bilan_model.dart';
import 'package:fellous_clinic/models/certificates%20types/certificat_model.dart';
import 'package:fellous_clinic/models/consultation/consultation_model.dart';
import 'package:fellous_clinic/models/medecins/medecins_model.dart';
import 'package:fellous_clinic/models/patient/patient_model.dart';
import 'package:fellous_clinic/app/dependencies/binding.dart';
import 'package:fellous_clinic/view/intro/intro_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:window_manager/window_manager.dart';

void main() async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  WidgetsFlutterBinding.ensureInitialized();
  String hiveBoxPath = '${appDocDir.path}/CLINIQUE';
  Directory(hiveBoxPath).create(recursive: true);
  
  await Hive.initFlutter(hiveBoxPath);
  Hive.registerAdapter<PatientModel>(PatientModelAdapter());
  Hive.registerAdapter<ConsultationModel>(ConsultationModelAdapter());
  Hive.registerAdapter<BilanModel>(BilanModelAdapter());
  Hive.registerAdapter<CertificatModel>(CertificatModelAdapter());
  Hive.registerAdapter<MedecinsModel>(MedecinsModelAdapter());
  HomePageBinding().dependencies();
  await windowManager.ensureInitialized();

  // Set window options, like the minimum size, center the window, etc.
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1440, 1080),
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    //   await windowManager.setFullScreen(true);
    await windowManager.show();
    await windowManager.focus();
  });
  runApp(ScreenUtilInit(
    designSize: const Size(1440, 1080),
    minTextAdapt: true,
    builder: (context, child) => GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Themes.theme,
      getPages: AppPages.pages,
      initialRoute: "/intro",
      home: const IntroPage(),
    ),
  ));
}
