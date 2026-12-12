import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiEndpoints {
  // Localhost Base URL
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

  // Cities Endpoint (for pagination)
  static String getCitiesUrl(int page, int limit) =>
      "$baseUrl/cities?page=$page&limit=$limit";
}
