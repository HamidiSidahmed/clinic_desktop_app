import 'package:fellous_clinic/app/utils/colors.dart';
import 'package:fellous_clinic/controller/home%20page/side_bar_controller.dart';
import 'package:fellous_clinic/view/home/side%20bar/side_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomePage extends GetView<SideBarController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: grey,
        body: Column(
          children: [
            const SideBar(),
            Builder(builder: (context) {
              return SizedBox(
                  width: 1.sw,
                  child: GetBuilder<SideBarController>(
                    builder: (controller) => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, animation) {
                        final opacities =
                            Tween<double>(begin: 0, end: 1).animate(animation);
                        final positions = Tween<Offset>(
                                begin: const Offset(0, 1), end: Offset.zero)
                            .animate(animation);
                        return FadeTransition(
                          opacity: opacities,
                          child: SlideTransition(
                            position: positions,
                            child: child,
                          ),
                        );
                      },
                      child: controller.currentPage,
                    ),
                  ));
            })
          ],
        ));
  }
}
