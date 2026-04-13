import 'package:layanan_app/services/api_service.dart';

class ProfileService {
  static Future getProfile() async {
    var response = await ApiService.get("profile");
    return response;
  }
}
