
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';


AppBar buildFormAppBar({
  required BuildContext context,
  required String title,
}) {
  return AppBar(
    foregroundColor: Colors.white,
    backgroundColor: primaryColor,
    title: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.of(context).pop(),
    ),
    actions: [
      TextButton(
        onPressed: () {
          Nav.back();
        },
        child: const Text('Batalkan', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
      ),
    ],
  );
}