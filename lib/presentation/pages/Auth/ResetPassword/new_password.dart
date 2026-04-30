// lib/reset_password_screen.dart

import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_color.dart';

class NewPassword extends StatelessWidget {
  const NewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: 160,
                child: Image.asset('assets/images/logo-pink.png'),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Container(

                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: psqColor,
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Center(
                        child: const Text(
                          'Sila isi Kata Laluan Baharu',
                          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 50),
                      Text(
                        'Kata Laluan Baharu',
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                      ),
                      const SizedBox(height: 5),
                      const TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide.none
                            ),),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Pengesahan Kata Laluan',
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                      ),
                      const SizedBox(height: 5),
                      const TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide.none
                          ),),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:  Padding(
        padding: const EdgeInsets.all(15),
        child:  Expanded(
          child: MaterialButton(
            onPressed: () {
              Nav.toAll(WelcomePage());
            },
            color: primaryColor,      // Properti langsung
            textColor: whiteColor,    // Properti langsung
            padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Text('Sahkan Kata Laluan'),
          ),
        )
      ),
    );
  }
}