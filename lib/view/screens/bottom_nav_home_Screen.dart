import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:nimbus_weather_app/controller/bottom_nav_controller.dart';
import 'package:nimbus_weather_app/utils/app_assets.dart';
import 'package:nimbus_weather_app/utils/app_colors.dart';

class BottomNavHomeScreen extends StatelessWidget {
  BottomNavHomeScreen({super.key});

  final BottomNavController bottomNavController =
  Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        backgroundColor: AppColors.whiteColor,

        body: bottomNavController
            .listofscreens[bottomNavController.selectIndex.value],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: bottomNavController.selectIndex.value,
          onTap: bottomNavController.onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.whiteColor,
          selectedItemColor: AppColors.blueColor,
          unselectedItemColor: AppColors.greyColor,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.expolerIcon,
                width: 24,
                height: 24,
              ),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.FavoritesIcon,
                width: 24,
                height: 24,
              ),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppAssets.profileIcon,
                width: 24,
                height: 24,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}