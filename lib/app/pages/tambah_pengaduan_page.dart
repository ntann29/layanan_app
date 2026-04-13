import 'package:flutter/material.dart';
import 'package:layanan_app/services/pengaduan_service.dart';

class TambahPengaduanPage extends StatefulWidget {
  const TambahPengaduanPage({super.key});

  @override
  State<TambahPengaduanPage> createState() => _TambahPengaduanPageState();
}

class _TambahPengaduanPageState extends State<TambahPengaduanPage> {
  String jenis = "pengaduan";
  String kategori = "fasilitas";

  final deskripsiController = TextEditingController();

  bool loading = false;

  void kirim() async {
    if (deskripsiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Data tidak boleh kosong"),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    var response = await PengaduanService.tambahPengaduan(
      jenis,
      kategori,
      deskripsiController.text,
    );

    setState(() {
      loading = false;
    });

    if (response['status'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pengaduan berhasil dikirim"),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Gagal kirim pengaduan"),
        ),
      );
    }
  }

  InputDecoration inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      /// APPBAR
      appBar: AppBar(
        title: const Text("Tambah Pengaduan/Saran"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// CARD FORM
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// JENIS
                    const Text(
                      "Jenis",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField(
                      value: jenis,
                      decoration: inputStyle("Pilih jenis"),
                      items: const [
                        DropdownMenuItem(
                          value: "pengaduan",
                          child: Text("Pengaduan"),
                        ),
                        DropdownMenuItem(
                          value: "saran",
                          child: Text("Saran"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          jenis = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    /// KATEGORI
                    const Text(
                      "Kategori",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField(
                      value: kategori,
                      decoration: inputStyle("Pilih kategori"),
                      items: const [
                        DropdownMenuItem(
                          value: "fasilitas",
                          child: Text("Fasilitas"),
                        ),
                        DropdownMenuItem(
                          value: "akademik",
                          child: Text("Akademik"),
                        ),
                        DropdownMenuItem(
                          value: "sarana sekolah",
                          child: Text("Sarana Sekolah"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          kategori = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    /// DESKRIPSI
                    const Text(
                      "Isi Pengaduan / Saran",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: deskripsiController,
                      maxLines: 5,
                      decoration: inputStyle(
                        "Tulis pengaduan atau saran...",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : kirim,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: loading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Kirim",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
