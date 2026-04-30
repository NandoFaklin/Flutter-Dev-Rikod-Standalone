import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/ResetPassword/reset_password.dart';
import 'package:rikod_dev/presentation/pages/Bantuan/bantuan_dashboard.dart';
import 'package:rikod_dev/presentation/pages/Settings/ResetPassword/reset_pasword.dart';
import 'package:rikod_dev/presentation/pages/Settings/Terma/terma_syarat.dart';
import 'package:rikod_dev/presentation/pages/khursus/khursus_dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_asset.dart';
import '../../../core/constants/app_color.dart';
import '../../../core/utilis/custom_popup.dart';
import '../../../data/provider/provider_auth.dart';
import '../BayarBiaya/bayar_biaya.dart';
import '../KadAhli/kad_ahli.dart';
import '../Sasaran/sasaran.dart';
import 'DeleteAcount/penghapusan_1.dart';
import 'EditProfile/edit_dashboard.dart';


class SettingDashboard extends StatelessWidget {
  const SettingDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
              onTap: Nav.back,
              child: Image.asset('assets/images/back.png',fit: BoxFit.cover,height: 90,)),
        ),
        title:  Text('Tetapan aplikasi',style: TextStyle(color: Colors.white,),),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: double.infinity, // full ke samping
            height: 20, // bebas kamu atur
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(45),
                bottomRight: Radius.circular(45),
              ),
            ),
          ),

          MenuItem(
            title: "Ubah profil",
            icon: CupertinoIcons.profile_circled,
            onTap: () {
                Nav.to(UserProfileScreen());
              // CustomPopup.showComingSoon(context);
            },
          ),
          MenuItem(
            title: "Ubah Kata Laluan",
            icon: Icons.key,
            onTap: () {
              Nav.to(ForgotPasswordScreen());
              // CustomPopup.showComingSoon(context);
            },
          ),
          MenuItem(
            title: "Terma & Syarat",
            icon: CupertinoIcons.news,
            onTap: () {
              Nav.to(TermsPage());
              // CustomPopup.showComingSoon(context);
            },
          ),
          MenuItem(
            title: "Pusat Bantuan",
            icon: Icons.help_outline,
            onTap: () {
              // Nav.to(BantuanDashboard());
              CustomPopup.showComingSoon(context);
            },
          ),
      MenuItem(
        title: "Hapus Akaun",
        icon: Icons.delete,
        color: Colors.red,
        onTap: () async {
          const url = 'https://staging.datappk.com/help/delete-account';

          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(
              Uri.parse(url),
              mode: LaunchMode.externalApplication, // buka di browser luar
            );
          } else {
            throw 'Tidak dapat membuka link: $url';
          }
        },
      ),
          MenuItem(
            title: "Log Keluar",
           icon: Icons.logout_sharp,
            color: Colors.red,
            onTap: () {
              Provider.of<ProviderAuth>(
                context,
                listen: false,
              ).logOut(context);
            },
          ),
        ],
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final String title;
  final IconData icon; // lebih baik pakai IconData, biar fleksibel
  final VoidCallback onTap;
  final Color color; // tambahin warna

  const MenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.color = Colors.black, // default warna hitam
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Icon(icon, color: color), // pakai warna dari parameter
            const SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(fontSize: 17, color: color), // warna juga ke text
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Icon(CupertinoIcons.forward, color: color),
          ],
        ),
      ),
    );
  }
}



