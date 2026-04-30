import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_color.dart';
import '../qr/qr.dart';

class BusinessInfoCard extends StatelessWidget {
  final String businessName;
  final String imagePath;
  final String scanImage;

  const BusinessInfoCard({
    super.key,
    required this.businessName,
    required this.imagePath,
    required this.scanImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: greyColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black45),
      ),
      child: Row(
        children: [
          Image.asset(imagePath, width: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Perniagaan anda sebagai,"),
                Text(
                  businessName,
                  style: const TextStyle(
                    color: Colors.pink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
              onTap: () {
                Nav.to(QrDigitalPage());
              },
              child: Image.asset(scanImage, width: 40)),
        ],
      ),
    );
  }
}
