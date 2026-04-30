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

class HeaderCommon extends StatefulWidget {
  const HeaderCommon({super.key});

  @override
  State<HeaderCommon> createState() => _HeaderCommonState();
}

class _HeaderCommonState extends State<HeaderCommon> {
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
        return Column(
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

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(dataGlobal.profileData?.email ?? "",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16),),
                  ),
                  const SizedBox(height: 15),
                  // Detail Info
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    clipBehavior: Clip.hardEdge, // penting untuk memotong child!
                    child: Image.asset(
                      'assets/images/banner_home.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
            SizedBox(height: 20,),
            BusinessInfoCard(
              imagePath: 'assets/images/Ellipse 634.png',
              businessName: dataGlobal.profileData?.nameOfBusiness ?? "",
              scanImage: 'assets/images/Scan.png',
            ),
          ],
        );
      },
    );
  }
}


