import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Home/fitur/InfoGeran/geran_dashboard.dart';
import 'package:rikod_dev/presentation/pages/Home/fitur/InfoLesenNiaga/lesen_dashboard.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/app_asset.dart';
import '../../../../../core/utilis/ad_hepler.dart';
import '../../../../../core/utilis/custom_popup.dart';
import '../../../BayarBiaya/bayar_biaya.dart';
import '../../../Dompet/dompet_dashboard.dart';
import '../../../MyBazzar/mybazzar_dashboard.dart';
import '../../../Rikod/Invoice/invoice_dashboard.dart';
import '../../../Rikod/Resit/resit_list.dart';
import '../../../Rikod/SebutHarga/sebut_harga.dart';
import '../../../khursus/khursus_dashboard.dart';
import '../../menulainnya.dart';
import '../InfoPinjaman/pinjaman_dashboard.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            MenuItem(
              title: "Rikod",
              imagePath: 'assets/images/Icon-rekod.png',
              // onTap: () => Nav.to(SenaraiProdukPage()),
              onTap: () => Nav.to(RekodDashboard()),
            ),
            MenuItem(
              title: "MyBzar",
              imagePath: 'assets/images/Icon-my bazzar.png',
              // onTap: () => Nav.to(MyBazzarDashboard()),
              onTap: () =>   CustomPopup.showComingSoon(context),
//               onTap: () {
//                 AdHelper.loadInterstitialAd();
// // ... misalnya setelah user selesai aksi
//                 AdHelper.showInterstitialAd();
//
//               },
            ),
            MenuItem(
              title: "Bayar Bill",
              imagePath: 'assets/images/Icon-card.png',
              // onTap: () => Nav.to(BayarBiaya()),
              onTap: () =>   CustomPopup.showComingSoon(context),
            ),
            MenuItem(title: "Info Lesen Niaga", imagePath: 'assets/images/Icon-niaga.png',
            //     onTap: () {
            //   Nav.to(ResitPage());
            // }
              onTap: () {
                Nav.to(LesenDashboard());
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            MenuItem(
              title: "Info Latihan",
              imagePath: 'assets/images/Icon-info latihan.png',
              onTap: () {
                Nav.to(KhursusDashboard());
              },
            ),
            MenuItem(
              title: "Info Geran",
              imagePath: 'assets/images/Icon-info geran.png',
              onTap: () {
               Nav.to(GeranDashboard());
              },
            ),
            MenuItem(
              title: "Info Pinjaman",
              imagePath: 'assets/images/Icon-peminjaman.png',
              // onTap: () => Nav.to(DompetDashboard()),
              onTap: () =>  Nav.to(PinjamanDashboard()),
            ),
            MenuItem(
              title: "Lain Lain",
              imagePath: 'assets/images/Icon-lain lain.png',
              onTap: () {
                Nav.to(Menulainnya());
              },
            ),
          ],
        ),
      ],
    );
  }
}

class MenuItem extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const MenuItem({
    super.key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 80,
            child: Image.asset(imagePath, fit: BoxFit.fitWidth),
          ),
      Text(
        title,
        style: TextStyle(
          fontSize: MediaQuery.of(context).size.width * 0.03, // 3% dari lebar layar
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      )

      ],
      ),
    );
  }
}
