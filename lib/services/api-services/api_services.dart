
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class ApiServices {
  Future<dynamic> getMethod(String completeUrl) async {
    try {
      http.Response response = await http.get(
        Uri.parse(completeUrl),
      );

      return returnResponse(response);
    } catch (e) {
      print("GET API Error: $e");
      rethrow;
    }
  }

  Future<dynamic> postMethod(
      String completeUrl,
      Map<String, dynamic> apiBody,
      ) async {
    try {
      print("POST API URL: $completeUrl");
      print("Request Body: ${jsonEncode(apiBody)}");

      http.Response response = await http.post(
        Uri.parse(completeUrl),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(apiBody),
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      return returnResponse(response);
    } catch (e) {
      print("POST API Error: $e");
      rethrow;
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return response.body;

      case 400:
        Get.snackbar("Error", "Bad Request: ${response.body}");
        throw Exception("Bad Request: ${response.body}");

      case 401:
        Get.snackbar("Error", "Invalid email or password");
        throw Exception("Unauthorized: ${response.body}");

      case 403:
        throw Exception("Forbidden: ${response.body}");

      case 404:
        throw Exception("Not Found: ${response.body}");

      case 500:
        throw Exception("Server Error: ${response.body}");



      case 409:

        var responseData = jsonDecode(response.body);
        Get.snackbar("Error", responseData["error"]["message"],);
        throw Exception(responseData["error"]["message"]);

      default:
        throw Exception(
          "Status: ${response.statusCode}, Body: ${response.body}",
        );
    }
  }
}
