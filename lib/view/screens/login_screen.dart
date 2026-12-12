
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:nimbus_weather_app/controller/auth_controller_new.dart';
import 'package:nimbus_weather_app/utils/app_colors.dart';
import 'package:nimbus_weather_app/utils/app_assets.dart';
import 'package:nimbus_weather_app/view/components/custom_button.dart';
import 'package:nimbus_weather_app/view/components/custom_text_field.dart';

import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthControllerNew loginController =
    Get.put(AuthControllerNew());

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
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.blackColor,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Log in to see weather for the cities you care about.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: AppColors.greyColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 35),

                CustomTextField(
                  label: 'Email Address',
                  hintText: 'Enter your email address',
                  controller: emailController,
                ),

                const SizedBox(height: 22),

                CustomTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  isPassword: true,
                  controller: passwordController,
                ),

                const SizedBox(height: 8),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blueColor,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                Obx(() {
                  if (loginController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  return CustomButton(
                    text: 'Log In',
                    onPressed: () {
                      loginController.login(
                        emailController.text.trim(),
                        passwordController.text,
                      );
                    },
                  );
                }),

                const SizedBox(height: 28),

                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        'New to Nimbus? ',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.greyColor,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const SignupScreen());
                        },
                        child: const Text(
                          'Create an Account',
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
