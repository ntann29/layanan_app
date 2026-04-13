import 'package:shared_preferences/shared_preferences.dart';
import 'package:layanan_app/services/api_service.dart';

class AuthService {
  static Future login(String email, String password) async {
    var response = await ApiService.post(
      "login",
      {"email": email, "password": password},
    );

    print(response);

    if (response != null && response['access_token'] != null) {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('token', response['access_token']);
      await prefs.setString('name', response['data']['name']);
      await prefs.setString('email', response['data']['email']);
      await prefs.setString('role', response['data']['role'] ?? '');
      await prefs.setString('nisn', response['data']['nisn'] ?? '');
      await prefs.setString('jenis_kelamin', response['data']['jenis_kelamin'] ?? '');
      await prefs.setString('kelas', response['data']['kelas'] ?? '');
      await prefs.setString('no_hp', response['data']['no_hp'] ?? '');
      await prefs.setString('alamat', response['data']['alamat'] ?? '');
    }

    return response;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') != null;
  }

  static Future logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
}
