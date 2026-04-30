import 'package:rikod_dev/core/utilis/loading_page.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/no_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/provider/provider_mesej_notifikasi.dart';

// Definisikan warna utama agar konsisten dan mudah diubah di satu tempat.
const Color primaryColor = Color(0xFFF06292); // Warna pink yang sesuai dengan gambar

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    // 🔹 panggil API saat halaman dibuka
    Future.microtask(() {
      context.read<ProviderMesejNotifikasi>().getMesejList(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mesejProvider = context.watch<ProviderMesejNotifikasi>();
    final mesejList = mesejProvider.mesejList;
    final isLoading = mesejProvider.isLoadingMesej;

    return Scaffold(
      appBar: _buildAppBar(),
      // body: _buildNotificationList(),
      // body: NoData(),
      body: isLoading
          ? const LoadingPage()
          : mesejList.isEmpty
          ?  NoData()
          : _buildNotificationList(context,mesejList),
      backgroundColor: Colors.white, // Latar belakang utama halaman
    );
  }

  /// AppBar yang dirancang khusus untuk halaman ini.
  /// Memisahkan widget kompleks ke dalam method pribadi membuat kode lebih bersih.
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: primaryColor,
      elevation: 0, // Menghilangkan bayangan untuk tampilan yang lebih datar
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Nav.back();
          // Aksi ketika tombol kembali ditekan, misalnya: Navigator.pop(context);
        },
      ),
      title: const Text(
        'Notifikasi',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        // Menggunakan TextButton untuk aksi yang jelas dan mudah diakses
        TextButton(
          onPressed: () {
            // Aksi untuk membersihkan notifikasi
          },
          child: const Text(
            'Bersihkan Notifikasi',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ],
    );
  }

  /// ListView untuk menampilkan daftar notifikasi.
  /// Menggunakan ListView.builder lebih efisien untuk daftar yang panjang.
  Widget _buildNotificationList(BuildContext context, List mesejList) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      itemCount: mesejList.length,
      itemBuilder: (context, index) {
        final msg = mesejList[index];
        // Memanggil widget terpisah untuk setiap item notifikasi
        return _NotificationItem(
          title: msg.title,
          date: msg.createdAt.toString().substring(0, 10),
        );
      },
    );
  }
}

/// Widget khusus untuk merepresentasikan satu item notifikasi.
/// Ini adalah praktik yang baik untuk membuat komponen UI yang dapat digunakan kembali.
class _NotificationItem extends StatelessWidget {
  final String title;
  final String date;

  const _NotificationItem({
    required this.title,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.grey[200], // Warna latar belakang item
        borderRadius: BorderRadius.circular(10.0), // Sudut yang membulat
      ),
      child: Row(
        children: [
          // Avatar dengan gambar
          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.white,
            // Menggunakan padding agar gambar tidak terlalu mepet ke tepi CircleAvatar
            child: Padding(
              padding: EdgeInsets.all(4.0),
              child: Image(
                image: AssetImage('assets/images/icok bazzar.png'),
              ),
            ),
          ),
          const SizedBox(width: 16.0), // Memberi jarak antara avatar dan teks

          // Menggunakan Expanded agar teks judul mengisi ruang yang tersedia
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(width: 16.0), // Memberi jarak antara judul dan tanggal

          // Teks untuk tanggal
          Text(
            date,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}