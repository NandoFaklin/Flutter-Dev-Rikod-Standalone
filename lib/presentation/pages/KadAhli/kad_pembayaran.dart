// lib/screens/pembayaran_screen.dart
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/KadAhli/kad_preview.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_color.dart';
import '../../../core/utilis/pink_button.dart';


class KadPembayaran extends StatelessWidget {
  const KadPembayaran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Jenis Pembayaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildSelectedCourseCard(),
            const SizedBox(height: 24),
            const Text('Terma & Syarat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras nisi lectus, sagittis eu porta non, fermentum a leo. Donec pellentesque eu odio ut interdum. Fusce faucibus varius viverra.',
              style: TextStyle(color: Colors.black54, height: 1.5),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomButton(context),
    );
  }

  Widget _buildSelectedCourseCard() {
    return Card(
      shadowColor: primaryColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/Kad Peniagaan.png',
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pengaktifan Kad Usahawan', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Yuran Kursus', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 10,),
                  const Text('MYR 30.0', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceDetails() {
    return Column(
      children: [
        _priceRow('Product:', 'RM35.0'),
        const SizedBox(height: 8),
        _priceRow('Good & Service Tax:', 'RM0.0'),
        const SizedBox(height: 8),
        _priceRow('Customer Service Fee:', 'RM0.0'),
        const SizedBox(height: 8),
        _priceRow('Jumlah:', 'RM35.0', isTotal: true),
      ],
    );
  }

  Widget _priceRow(String label, String amount, {bool isTotal = false}) {
    final style = TextStyle(
      fontSize: isTotal ? 18 : 16,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(amount, style: style),
      ],
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Container(
      height: 175,
      margin: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
      child: Column(
        children: [
          _buildPriceDetails(),
          SizedBox(height: 5,),
          CustomButton(
            ukuran: 10,
            text: "Pembayaran",
            onPressed: () {
              Nav.toAll(KadPreview());
            },
          ),

        ],
      ),
    );
  }
}