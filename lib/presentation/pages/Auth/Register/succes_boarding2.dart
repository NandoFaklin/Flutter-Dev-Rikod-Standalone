import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/presentation/pages/Auth/Register/succes_boarding3.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/costum_bg.dart';
import '../../../../core/utilis/nav_utils.dart';

class SuccesBoarding2 extends StatelessWidget {
  const SuccesBoarding2({super.key});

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
              Text("Lengkapkan maklumat perniagaaan terlebih dahulu",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800),),
              GapHeight.md,
              Text("Dokumen yang dijana dalam aplikasi adalah berdasarkan dari maklumat perniagaan anda",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w400),),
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
                          color: primaryColor,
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
                          Nav.to(SuccesBoarding3());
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
