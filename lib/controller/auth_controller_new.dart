
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:nimbus_weather_app/services/local_storage/local_storage.dart';
import 'package:nimbus_weather_app/services/local_storage/local_storage_keys.dart';
import 'package:nimbus_weather_app/view/screens/bottom_nav_home_screen.dart';

import '../services/api-services/api_endpoints.dart';
import '../services/api-services/api_services.dart';

class AuthControllerNew extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> login(String email, String password) async {
    isLoading.value = true;

    try {
      var responseFromAPI = await ApiServices().postMethod(
        ApiEndpoints.loginUrl,
        {
          "email": email,
          "password": password,
        },
      );

      // Extract access token from API response
      String extractedAccessToken =
          jsonDecode(responseFromAPI)["token"] ?? "";

      // Save access token to local storage
      LocalStorage.saveData(
        key: LocalStorageKeys.accessToken,
        dataToSave: extractedAccessToken,
      );

      if (kDebugMode) {
        debugPrint("Login response received successfully");
      }

      Get.snackbar(
        "Success",
        "Login successful!",
      );

      Get.offAll(() => BottomNavHomeScreen());
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signup(
      String name,
      String email,
      String password,
      ) async {
    isLoading.value = true;

    try {
      var responseFromAPI = await ApiServices().postMethod(
        ApiEndpoints.registerUrl,
        {
          "name": name,
          "email": email,
          "password": password,
        },
      );

      // Extract access token from API response
      String extractedAccessToken =
          jsonDecode(responseFromAPI)["token"] ?? "";

      // Save access token to local storage if provided
      if (extractedAccessToken.isNotEmpty) {
        LocalStorage.saveData(
          key: LocalStorageKeys.accessToken,
          dataToSave: extractedAccessToken,
        );
      }

      if (kDebugMode) {
        debugPrint("Signup response received successfully");
      }

      Get.snackbar(
        "Success",
        "Account created successfully!",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
