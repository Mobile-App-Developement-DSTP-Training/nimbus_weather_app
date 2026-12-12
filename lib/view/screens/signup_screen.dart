
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nimbus_weather_app/utils/app_colors.dart';
import 'package:nimbus_weather_app/utils/app_assets.dart';
import 'package:nimbus_weather_app/controller/auth_controller_new.dart';

import '../components/custom_button.dart';
import '../components/custom_text_field.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthControllerNew signupController =
    Get.put(AuthControllerNew());

    final TextEditingController nameController =
    TextEditingController();

    final TextEditingController emailController =
    TextEditingController();

    final TextEditingController passwordController =
    TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),

                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: AppColors.blueColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppAssets.LoginSignupIcon,
                      height: 32,
                      width: 32,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.blackColor,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Save cities and notes, and sync them on every device.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 35),

                CustomTextField(
                  label: 'Full Name',
                  hintText: 'Enter your full name',
                  controller: nameController,
                ),

                const SizedBox(height: 22),

                CustomTextField(
                  label: 'Email Address',
                  hintText: 'Enter your email address',
                  controller: emailController,
                ),

                const SizedBox(height: 22),

                CustomTextField(
                  label: 'Password',
                  hintText: 'Create a password',
                  isPassword: true,
                  controller: passwordController,
                ),

                const SizedBox(height: 30),

                Obx(() {
                  return Column(
                    children: [
                      signupController.isLoading.value
                          ? const Center(
                        child: CircularProgressIndicator(),
                      )
                          : CustomButton(
                        text: 'Create Account',
                        onPressed: () {
                          signupController.signup(
                            nameController.text.trim(),
                            emailController.text.trim(),
                            passwordController.text,
                          );
                        },
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 28),

                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.greyColor,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: const Text(
                          'Log In',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.blueColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
