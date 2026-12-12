import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiEndpoints {
  // Localhost configuration based on running platform:
  // - Android Emulator: 10.0.2.2 (points to host PC's localhost)
  // - iOS Simulator / Desktop / Web: 127.0.0.1 / localhost
  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost:5000/api/v1";
    } else if (Platform.isAndroid) {
      return "http://10.0.2.2:5000/api/v1";
    } else {
      return "http://127.0.0.1:5000/api/v1";
    }
  }

  // Authentication Endpoints
  static String get registerUrl => "$baseUrl/auth/register";
  static String get loginUrl => "$baseUrl/auth/login";
  static String get currentUserUrl => "$baseUrl/auth/me";

  // Cities Endpoint (helper for Explore Screen compatibility)
  static String getCitiesUrl(int page, int limit) =>
      "$baseUrl/cities?page=$page&limit=$limit";
}
