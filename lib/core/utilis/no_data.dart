import 'package:flutter/material.dart';

import '../constants/app_color.dart';


class NoData extends StatelessWidget {
  const NoData({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logoapp.png',height: 150,),
            SizedBox(height: 10,),
            Text('Tiada data tersedia.',style: TextStyle(color: primaryColor,fontSize: 15,fontWeight: FontWeight.bold,),)

          ],
        ),
      ),
    );
  }
}
