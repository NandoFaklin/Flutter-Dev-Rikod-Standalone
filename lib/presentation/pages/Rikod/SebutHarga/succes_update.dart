import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/material.dart';

import '../Invoice/invoice.dart';

// Fungsi helper untuk memanggil dialog
void showSuccessPopup(BuildContext context) {
  showDialog(
    context: context,
    // barrierDismissible: false, // Opsional: user harus menekan tombol
    builder: (BuildContext context) {
      return const SuccessPopupDialog(); // Widget dialog kustom kita
    },
  );
}

/// Ini adalah widget inti dari pop-up Anda.
/// Dibuat sebagai StatelessWidget agar bersih dan reusable.
class SuccessPopupDialog extends StatelessWidget {
  const SuccessPopupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // Mengatur bentuk dialog agar memiliki sudut membulat (rounded corners)
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      // Padding di dalam konten dialog
      contentPadding: const EdgeInsets.all(24.0),
      // Konten utama dialog
      content: Column(
        mainAxisSize: MainAxisSize.min, // Agar tinggi dialog pas dengan konten
        children: [
          // 1. Teks Judul (RIKOD POS)
          const Text(
            'RIKOD POS',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
              letterSpacing: 1.1, // Memberi sedikit jarak antar huruf
            ),
          ),
          const SizedBox(height: 24.0), // Jarak

          // 2. Gambar sukses (sesuai permintaan)
          Image.asset(
            'assets/images/success.png',
            height: 80.0,
            width: 80.0,
          ),
          const SizedBox(height: 24.0), // Jarak

          // 3. Teks Status
          const Text(
            'Invois Berjaya dibuat!',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32.0), // Jarak lebih besar sebelum tombol

          // 4. Tombol 1 (Filled)
          SizedBox(
            width: double.infinity, // Tombol selebar dialog
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor, // Warna latar tombol
                foregroundColor: Colors.white, // Warna teks
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () {
                Nav.toAll(InvoisPage()); // Tutup dialog
              },
              child: const Text('Pergi ke laman invois'),
            ),
          ),
          const SizedBox(height: 12.0), // Jarak antar tombol

          // 5. Tombol 2 (Outlined)
          SizedBox(
            width: double.infinity, // Tombol selebar dialog
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor, // Warna teks
                side:  BorderSide(
                    color: primaryColor, width: 1.5), // Warna border
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () {
                // TODO: Tambahkan aksi "Kembali ke Laman RIkod"
               Nav.toAll(RekodDashboard()) ;// Tutup dialog
              },
              child: const Text('Kembali ke Laman RIkod'),
            ),
          ),
        ],
      ),
    );
  }
}