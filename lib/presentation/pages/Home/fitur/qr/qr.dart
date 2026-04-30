import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Clipboard
import 'package:share_plus/share_plus.dart'; // Share
import 'package:flutter_svg/flutter_svg.dart';

class QrDigitalPage extends StatelessWidget {
  const QrDigitalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          "QR Digital",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header Card (Profile)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage:
                        dataGlobal.profileData?.photoProfile != null
                        ? NetworkImage(
                            dataGlobal.profileData?.photoProfile ?? '',
                          )
                        : const AssetImage("assets/images/man_236832.png")
                              as ImageProvider,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dataGlobal.profileData?.fullname ?? "",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        dataGlobal.profileData?.nameOfBusiness ?? "",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: pinkColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoRow(
                    title: "Email",
                    value: dataGlobal.profileData?.email ?? "-",
                  ),
                  InfoRow(
                    title: "No. Telefon",
                    value: dataGlobal.profileData?.phoneNumber ?? "-",
                  ),
                  InfoRow(
                    title: "Lesen Niaga",
                    value: dataGlobal.profileData?.lesenNiaga ?? "-",
                  ),
                  InfoRow(
                    title: "Akaun Bank Semasa",
                    value: dataGlobal.profileData?.akaunBank ?? "-",
                  ),
                  //InfoRow(title: "Status Caruman Perkeso", value: dataGlobal.profileData?.statusPerkeso ?? ""),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Text QR
            const Text(
              "Silakan Scan QR ",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),

            dataGlobal.profileData?.qrCodeUrl != null &&
                    dataGlobal.profileData!.qrCodeUrl.endsWith(".svg")
                ? SvgPicture.network(
                    dataGlobal.profileData!.qrCodeUrl,
                    width: 300,
                    height: 300,
                    placeholderBuilder: (context) =>
                        const Center(child: CircularProgressIndicator()),
                  )
                : Image.network(
                    dataGlobal.profileData?.qrCodeUrl ?? "",
                    width: 300,
                    height: 300,
                    errorBuilder: (context, error, stackTrace) =>
                        const Text("Gambar tidak dapat dimuat"),
                  ),

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "No. Ahli : ${dataGlobal.profileData?.noAhli ?? ""}",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.black45,
                  ),
                ),
                GapWidth.md,
                InkWell(
                  onTap: () {
                    final link = dataGlobal.profileData?.noAhli ?? "";
                    if (link.isNotEmpty) {
                      Clipboard.setData(ClipboardData(text: link));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Berjaya disalin ke clipboard ✅"),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Link tidak tersedia ⚠️")),
                      );
                    }
                  },
                  child: Image.asset('assets/images/solar_copy-bold.png'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Link Box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      dataGlobal.profileData?.linKadDigital ?? "",
                      style: TextStyle(fontSize: 13, color: Colors.black87),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, color: Colors.pink),
                    onPressed: () {
                      final link = dataGlobal.profileData?.linKadDigital ?? "";
                      if (link.isNotEmpty) {
                        Clipboard.setData(ClipboardData(text: link));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Berjaya disalin ke clipboard ✅"),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Link tidak tersedia ⚠️"),
                          ),
                        );
                      }
                    },
                  ),

                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.blue),
                    onPressed: () {
                      final link = dataGlobal.profileData?.qrCodeUrl ?? "";
                      if (link.isNotEmpty) {
                        Share.share(
                          "Sila scan atau buka link ini untuk melihat QR saya:\n$link",
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Link tidak tersedia untuk dikongsi ⚠️",
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable info row
class InfoRow extends StatelessWidget {
  final String title;
  final String value;
  const InfoRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              "$title :",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
