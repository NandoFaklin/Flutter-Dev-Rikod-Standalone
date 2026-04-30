import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/khursus/khursus_dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_asset.dart';
import '../../../core/constants/app_color.dart';
import '../../../core/utilis/custom_popup.dart';
import '../BayarBiaya/bayar_biaya.dart';
import '../KadAhli/kad_ahli.dart';
import '../Sasaran/sasaran.dart';


class Menulainnya extends StatelessWidget {
  const Menulainnya({super.key});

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
        title:  Text('Aktivity',style: TextStyle(color: Colors.white,),),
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
            title: "Sasaran Perniagaan",
            imagePath: 'assets/images/fluent_shopping-bag-16-filled.png',
            // onTap: () => Nav.to(SasaranPage()),
            onTap: () =>  CustomPopup.showComingSoon(context)
          ),
          MenuItem(
            title: "Kad Usahawan",
            imagePath: 'assets/images/fluent_receipt-bag-20-filled.png',
            // onTap: () =>  CustomPopup.showComingSoon(context),
            onTap: () => Nav.to(KadAhli()),
          ),
          MenuItem(
            title: "Kursus & Latihan",
            imagePath: 'assets/images/fluent_receipt-money-24-filled.png',
            onTap: () {
              Nav.to(KhursusDashboard());
            },
          ),
          MenuItem(title: "Persatuan", imagePath: 'assets/images/fluent_receipt-money-24-filled.png', onTap: () =>  CustomPopup.showComingSoon(context),),
        ],
      ),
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
    return Padding(
      padding: const EdgeInsets.only(top: 20,bottom: 0,left: 20,right: 20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            SizedBox(width: 10,),
            SizedBox(
              height:35,
              width: 35,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            SizedBox(width: 20,),
            Text(
              title,
              style: const TextStyle(fontSize: 17),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            Icon(CupertinoIcons.forward)
          ],
        ),
      ),
    );
  }
}

