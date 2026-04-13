import 'package:layanan_app/services/api_service.dart';

class PengaduanService {
  static Future getPengaduan() async {
    var response = await ApiService.get("pengaduansaran");

    print("DATA PENGADUAN => $response");

    return response;
  }

  static Future tambahPengaduan(
    String jenis,
    String kategori,
    String deskripsi,
  ) async {
    var response = await ApiService.post(
      "pengaduansaran",
      {
        "jenis": jenis,
        "kategori": kategori,
        "deskripsi": deskripsi,
      },
    );

    return response;
  }
}
