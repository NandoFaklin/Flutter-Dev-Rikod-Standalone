import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/costum_bg.dart';
import '../../Home/costum_button_nav.dart';

class SuccesBoarding3 extends StatelessWidget {
  const SuccesBoarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        position: BgImagePosition.bottom,
        child: Padding(
          padding: const EdgeInsets.only(top: 80,right: 20,left: 20,bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(AppAsset.imgSplashScreen,height: 200,),
              GapHeight.xxl,
              GapHeight.xxl,
              GapHeight.xxl,
              GapHeight.xxl,
              GapHeight.xxl,
              GapHeight.xxl,
              Text("Dapatkan maklumat dan pengumuman terkini DataPPK di aplikasi",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800),),
              GapHeight.md,
              Text("Sebarang pengumuman dan berita khusus untuk semua ahli Datappk seperti acara, geran dan bantuan dimaklumkan di Aplikasi ini",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w400),),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //============================================= Loading
                  Row(
                    children: [
                      Container(
                        height: 11,
                        width: 11,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: greyColor,
                        ),
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      Container(
                        height: 11,
                        width: 11,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: greyColor,
                        ),
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      Container(
                        height: 11,
                        width: 11,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),

                  //================================================ Button
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Kembali",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      MaterialButton(
                        height: 48,
                        minWidth: 115,
                        color: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        onPressed: () {
                          Nav.toAll(CustomNavBarDemo());
                        },
                        child: Text(
                          "Seterusnya",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
