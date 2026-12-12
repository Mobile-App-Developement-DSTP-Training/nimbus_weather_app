
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:nimbus_weather_app/services/local_storage/local_storage.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage_keys.dart';
import 'package:nimbus_weather_app/utils/app_colors.dart';
import 'package:nimbus_weather_app/view/screens/login_screen.dart';
import 'package:nimbus_weather_app/view/screens/bottom_nav_home_screen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _navigate();
  }

  void _navigate() {
    _timer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;

      final String accessToken = LocalStorage.getData(
        key: LocalStorageKeys.accessToken,
      );

      if (accessToken.isEmpty) {
        Get.off(() => LoginScreen());
      } else {
        Get.off(() => BottomNavHomeScreen());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.blackColor,
              AppColors.blueColor,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App icon
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: AppColors.whiteColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: AppColors.whiteColor.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SvgPicture.asset(
                  'assets/icons/cloudsunIcon.svg',
                  colorFilter: const ColorFilter.mode(
                    AppColors.whiteColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // App name
            const Text(
              'Nimbus',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppColors.whiteColor,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 8),

            // Tagline
            Text(
              'Your smart weather companion',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.whiteColor.withValues(alpha: 0.75),
                letterSpacing: 0.5,
              ),
            ),

            const SizedBox(height: 80),

            // Loading indicator
            CircularProgressIndicator(
              strokeWidth: 3,
              color: AppColors.whiteColor.withValues(alpha: 0.8),
            ),
          ],
        ),
      ),
    );
  }
}
