import 'package:rikod_dev/core/constants/app_asset.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utilis/costum_bg.dart';
import 'on_boarding2.dart';

class OnBoarding1 extends StatelessWidget {
  const OnBoarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: primaryColor,
          image: DecorationImage(
            image: AssetImage(AppAsset.imgOnBoarding1),fit: BoxFit.cover, // biar full background
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Text('Kemaskan  perniagaan anda!',style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),),
              GapHeight.lg,
              Text('Atur produk anda, dan kemas inventori. Jadikan pengalaman berniaga  anda menjadi pengalaman yang menyenangkanpub add',style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black45,
              ),),
              GapHeight.xxl,
              GapHeight.xxl,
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
                  MaterialButton(
                    height: 48,
                    minWidth: 115,
                    color: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('onboarding_seen', true);
                      Nav.to(OnBoarding2());
                    },
                    child: Text(
                      "Seterusnya",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: whiteColor,
                      ),
                    ),
                  ),
                ],
              ),


            ]
          ),
        ),
      ),
    );
  }
}
