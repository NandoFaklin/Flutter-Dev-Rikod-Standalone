import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/data/provider/provider_auth.dart';
import 'package:rikod_dev/presentation/pages/Home/utama.dart';
import 'package:rikod_dev/presentation/pages/Laporan/laporan.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utilis/custom_popup.dart';
import '../../../core/utilis/pop_verify.dart';
import '../../../data/provider/provider_renewal.dart';
import '../Bantuan/bantuan_dashboard.dart';
import '../Mesej/mesej_dashboard.dart';
import '../Sasaran/sasaran.dart';
import 'fitur/Berita/berita_dashboard.dart';

class CustomNavBarDemo extends StatefulWidget {
  const CustomNavBarDemo({super.key});

  @override
  State<CustomNavBarDemo> createState() => _CustomNavBarDemoState();
}

class _CustomNavBarDemoState extends State<CustomNavBarDemo> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
    _cekVerify();
    });
  }

  Future<void> _cekVerify() async {
    final provider = Provider.of<ProviderAuth>(context, listen: false);
    await provider.cekVerifyEmail(context,'');

    final res = provider.verifyEmailResponse;

    if (res != null && res.data?.isVerified != '1') {
      // tampilkan popup
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => VerifyPopup(
          onConfirm: () {
            provider.sendEmail(context);
            // bisa lanjut ke halaman utama atau tindakan lain
          },
        ),
      );
    }
  }
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Utama(),
    const BeritaDashboard(),
    MesejPage(),
    const BantuanDashboard(),
    // const LaporanPage(),
    const SasaranPage(),
  ];

  void _onItemTapped(int index) {
    // index 3 = Bantuan, index 4 = Laporan
    if (index == 3 || index == 4) {
      CustomPopup.showComingSoon(context); // ✅ tampilkan popup
      return;
    }

    // Jika bukan Bantuan atau Laporan, tetap pindah halaman
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, "Utama", 0),
            _buildNavItem(Icons.article, "Berita", 1),
            _buildNavItem(Icons.chat_bubble, "Mesej", 2),
            _buildNavItem(Icons.pan_tool, "Bantuan", 3),
            _buildNavItem(Icons.bar_chart, "Laporan", 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 28,
            color: isSelected
                ? primaryColor
                : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected
                  ? primaryColor
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
