import 'package:layanan_app/services/api_service.dart';

class DashboardService {
  Future<Map<String, dynamic>> getDashboard() async {
    var response = await ApiService.get("dashboard");
    print("DASHBOARD => $response");
    return response;
  }
}
