import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../payment/failed.dart';
import '../payment/prosses.dart';
import '../payment/succes.dart';

class DetailReload extends StatefulWidget {
  const DetailReload({super.key});

  @override
  State<DetailReload> createState() => _DetailReloadState();
}

class _DetailReloadState extends State<DetailReload> {
  final TextEditingController phoneController = TextEditingController();
  bool useAccountPhone = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Detail Reload",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Produk dibeli
                const Text(
                  "Produk Dibeli",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        "assets/images/box.jpg",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Celcom Int Monthly Unl",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Text("Description"),
                        Text(
                          "MYR 35.0",
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 24),

                // Maklumat Anda
                const Text(
                  "Maklumat anda",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text("Kemana produk akan dikirimkan?"),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefixText: "+60 ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: useAccountPhone,
                      onChanged: (val) {
                        setState(() {
                          useAccountPhone = val ?? false;
                          if (useAccountPhone) {
                            phoneController.text = "123456789"; // contoh default
                          } else {
                            phoneController.clear();
                          }
                        });
                      },
                    ),
                    const Text("Gunakan nomor telefon akaun"),
                  ],
                ),
              ],
            ),
          ),

          // Ringkasan & Tombol
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSummaryRow("Produk :", "RM35.0"),
                _buildSummaryRow("Cukai :", "RM0.0"),
                _buildSummaryRow("Caj Tambahan :", "RM0.0"),
                const Divider(),
                _buildSummaryRow(
                  "Jumlah :",
                  "RM35.0",
                  isBold: true,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.timelapse, color: Colors.amber),
                              title: const Text("Process"),
                              onTap: () {
                                Navigator.pop(context); // tutup popup
                                Nav.to(ReloadStatusProsses()); // arahkan ke page process
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.check_circle, color: Colors.green),
                              title: const Text("Success"),
                              onTap: () {
                                Navigator.pop(context);
                                Nav.to(ReloadStatusSucces()); // arahkan ke page success
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.error, color: Colors.red),
                              title: const Text("Failed"),
                              onTap: () {
                                Navigator.pop(context);
                                Nav.to(ReloadStatusFailed()); // arahkan ke page failed
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },

                  child: const Text(
                    "Bayar Sekarang",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
