import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/app_asset.dart';
import '../../../../../core/constants/app_color.dart';
import '../../../../../data/data_source/data_global.dart';
import '../../../../../data/provider/provider_auth.dart';
import '../../../../../data/provider/provider_renewal.dart';
import '../../../Settings/Notifikasi/notifikasi.dart';
import '../../../Settings/settings_dashboard.dart';
import '../Renewal/permbaruan_keahlian.dart';
import '../qr/qr.dart';
import 'business_card.dart';

// sesuaikan juga dengan lokasi primaryColor, greyColor

class HeaderWithSearch extends StatefulWidget {
  const HeaderWithSearch({super.key});

  @override
  State<HeaderWithSearch> createState() => _HeaderWithSearchState();
}

class _HeaderWithSearchState extends State<HeaderWithSearch> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProviderAuth>(context, listen: false);
      provider.getProfile(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderAuth>(
      builder: (context, value, child) {
        final profile = value.profileResponse?.data;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xfff1749d), const Color(0xffb51874)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row logo dan icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        AppAsset.imgSplashScreen,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Nav.to(const NotificationScreen()),
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: greyColor,
                              child: Icon(Icons.notifications, size: 22),
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => Nav.to(SettingDashboard()),
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: greyColor,
                              child: Icon(Icons.settings),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Foto + Sapaan
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: profile?.photoProfile != null
                            ? NetworkImage(profile!.photoProfile!)
                            : const AssetImage("assets/images/man_236832.png")
                                  as ImageProvider,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Selamat datang kembali,",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            profile?.fullname ?? "Nama User",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  if (profile?.categoryPackage == 'Special')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoChip("Aktif hingga : ${profile?.activeAt ?? "-"}"),
                        _infoChip("No. Ahli : ${profile?.noAhli ?? "-"}"),
                      ],
                    ),
                  const SizedBox(height: 15),
                  if (profile?.categoryPackage == 'Special')
                    // Tombol QR Profil Web
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: GestureDetector(
                          onTap: () => Nav.to(QrDigitalPage()),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.qr_code, color: secondColor),
                              const SizedBox(width: 10),
                              Text(
                                "Klik untuk melihat QR Profil Web",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: secondColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 15),
                  Consumer<ProviderRenewal>(
                    builder: (context, value, child) {
                      final isExpired =
                          value.checkRenewalResponse?.data.isExpired == true;

                      return isExpired
                          ? InkWell(
                              onTap: () {
                                Nav.to(const MembershipRenewalScreen());
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.pink.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(
                                      Icons.warning,
                                      color: Color(0xFFAC0F0F),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Akaun Luput',
                                      style: TextStyle(
                                        color: Color(0xFFBF1D10),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink();
                    },
                  ),

                  const SizedBox(height: 15),

                  // Detail Info
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _infoRow("Email", profile?.email ?? "-"),
                        _infoRow("No. Telefon", profile?.phoneNumber ?? "-"),
                        if (profile?.categoryPackage == 'Special')
                          _infoRow("Lesen Niaga", profile?.lesenNiaga ?? "-"),
                        if (profile?.categoryPackage == 'Special')
                          _infoRow(
                            "Akaun Bank Semasa",
                            (profile?.akaunBank == null ||
                                    profile!.akaunBank ==
                                        "Tiada account bank didaftarkan")
                                ? "-"
                                : profile.akaunBank,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
            Positioned(
              bottom: -40,
              left: 20,
              right: 20,
              child: BusinessInfoCard(
                imagePath: 'assets/images/Ellipse 634.png',
                businessName: dataGlobal.profileData?.nameOfBusiness ?? "",
                scanImage: 'assets/images/Scan.png',
              ),
            ),
          ],
        );
      },
    );
  }
}

Widget _infoChip(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
    decoration: BoxDecoration(
      color: Colors.pink.shade200,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(text, style: TextStyle(color: Colors.white, fontSize: 8)),
  );
}

// Widget Row Info
Widget _infoRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label + " :",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 12,
          ),
        ),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    ),
  );
}
