import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_asset.dart';
import '../../../core/constants/app_color.dart';
import '../../../core/constants/gap.dart';
import '../Auth/welcome_page.dart';

class OnBoarding3 extends StatelessWidget {
  const OnBoarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: primaryColor,
          image: DecorationImage(
            image: AssetImage(AppAsset.imgOnBoarding3),fit: BoxFit.cover, // biar full background
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Text('Simpanan maklumat pelanggan',style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),),
                GapHeight.lg,
                Text('Simpan maklumat pelanggan yang pernah berbelanja, tambahkan maklumat baru untuk pelanggan yang baru berbelanja',style: GoogleFonts.poppins(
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
                            Nav.to(WelcomePage());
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


              ]
          ),
        ),
      ),
    );
  }
}
