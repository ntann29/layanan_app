import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static String baseUrl = "http://127.0.0.1:8000/api/";

  /// GET
  static Future get(String endpoint) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      var response = await http.get(
        Uri.parse(baseUrl + endpoint),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token"
        },
      );

      print("GET STATUS => ${response.statusCode}");
      print("GET BODY => ${response.body}");

      return jsonDecode(response.body);
    } catch (e) {
      print("GET ERROR => $e");

      return {"status": false, "message": "Tidak bisa connect ke server"};
    }
  }

  /// POST
  static Future post(String endpoint, Map data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      var response = await http.post(
        Uri.parse(baseUrl + endpoint),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Bearer $token"
        },
        body: data,
      );

      print("POST STATUS => ${response.statusCode}");
      print("POST BODY => ${response.body}");

      return jsonDecode(response.body);
    } catch (e) {
      print("POST ERROR => $e");

      return {"status": false, "message": "Tidak bisa connect ke server"};
    }
  }
}
