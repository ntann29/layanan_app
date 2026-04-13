import 'package:flutter/material.dart';
import 'package:layanan_app/app/pages/tambah_pengaduan_page.dart';
import 'package:layanan_app/services/pengaduan_service.dart';

class PengaduanPage extends StatefulWidget {
  const PengaduanPage({super.key});

  @override
  State<PengaduanPage> createState() => _PengaduanPageState();
}

class _PengaduanPageState extends State<PengaduanPage> {
  List pengaduan = [];
  List filteredPengaduan = [];

  bool loading = true;

  String sortBy = "terbaru";
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    loadPengaduan();
  }

  Future loadPengaduan() async {
    var response = await PengaduanService.getPengaduan();

    List data = response['data'];

    sortData(data);

    setState(() {
      pengaduan = data;
      filteredPengaduan = data;
      loading = false;
    });
  }

  /// 🔥 SORT
  void sortData(List data) {
    data.sort((a, b) {
      DateTime dateA = DateTime.parse(a['created_at']);
      DateTime dateB = DateTime.parse(b['created_at']);

      if (sortBy == "terbaru") {
        return dateB.compareTo(dateA);
      } else {
        return dateA.compareTo(dateB);
      }
    });
  }

  /// 🔥 SEARCH
  void searchData(String query) {
    setState(() {
      searchQuery = query;

      filteredPengaduan = pengaduan.where((item) {
        final deskripsi = item['deskripsi'].toLowerCase();
        final kategori = item['kategori'].toLowerCase();

        return deskripsi.contains(query.toLowerCase()) ||
            kategori.contains(query.toLowerCase());
      }).toList();
    });
  }

  Color getStatusColor(String status) {
    if (status == "proses") return Colors.orange;
    if (status == "selesai") return Colors.green;
    if (status == "ditolak") return Colors.red;
    return Colors.grey;
  }

  IconData getJenisIcon(String jenis) {
    if (jenis == "pengaduan") return Icons.report;
    if (jenis == "saran") return Icons.lightbulb;
    return Icons.feedback;
  }

  /// 🔥 FILTER BUTTON
  Widget _buildFilter(String title, String value) {
    bool isActive = sortBy == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          sortBy = value;
          sortData(pengaduan);
          searchData(searchQuery);
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF6C63FF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? const Color(0xFF6C63FF) : Colors.grey.shade300,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// 🔍 SEARCH BAR
  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: TextField(
        onChanged: searchData,
        decoration: InputDecoration(
          hintText: "Cari pengaduan...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      /// APPBAR
      appBar: AppBar(
        title: const Text("Data Pengaduan & Saran"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// 🔍 SEARCH
                _buildSearch(),

                /// 🔥 FILTER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _buildFilter("Terbaru", "terbaru"),
                      const SizedBox(width: 10),
                      _buildFilter("Terlama", "terlama"),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// LIST
                Expanded(
                  child: filteredPengaduan.isEmpty
                      ? const Center(
                          child: Text("Data tidak ditemukan"),
                        )
                      : RefreshIndicator(
                          onRefresh: () async {
                            await loadPengaduan();
                          },
                          child: ListView.builder(
                            padding: const EdgeInsets.all(20),
                            itemCount: filteredPengaduan.length,
                            itemBuilder: (context, index) {
                              var item = filteredPengaduan[index];

                              return Container(
                                margin: const EdgeInsets.only(bottom: 15),
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    )
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// HEADER
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              backgroundColor:
                                                  const Color(0xFF6C63FF),
                                              child: Icon(
                                                getJenisIcon(item['jenis']),
                                                color: Colors.white,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              item['jenis']
                                                  .toString()
                                                  .toUpperCase(),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                getStatusColor(item['status'])
                                                    .withOpacity(0.15),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            item['status'],
                                            style: TextStyle(
                                              color: getStatusColor(
                                                  item['status']),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 10),

                                    Text(
                                      "Kategori: ${item['kategori']}",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Text(item['deskripsi']),

                                    const SizedBox(height: 10),

                                    Text(
                                      item['created_at']
                                          .toString()
                                          .substring(0, 10),
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),

      /// FLOAT BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6C63FF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TambahPengaduanPage(),
            ),
          ).then((_) {
            loadPengaduan();
          });
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
