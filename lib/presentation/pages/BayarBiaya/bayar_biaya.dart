import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/BayarBiaya/Prepaid%20Reload/prepaid_reload.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_color.dart';
import 'Bill_Payment/payment_list.dart';
import 'Etc/etc_list.dart';

class BayarBiaya extends StatelessWidget {
  const BayarBiaya({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor, // biar nyatu sama background
        elevation: 0, // hilangin shadow
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          "QR Digital",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryColor, const Color(0xFF8e24aa)],
            begin: Alignment.topLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                "assets/images/Rectangle 99.png", // ganti dengan assetmu
                fit: BoxFit.cover,
              ),
            ),

            // Content
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GapHeight.xl,
                  // Menu shortcut
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _MenuItem(
                              icon: 'assets/images/ic-prepaid.png',
                              title: "Prepaid\nReload",
                              onTap: () => Nav.to(PrepaidReload(type: 'prepaid',)),
                            ),
                            _MenuItem(
                              icon: 'assets/images/Ic-Iddstd.png',
                              title: "IDD/STD",
                              onTap: () => Nav.to(PrepaidReload(type: 'IDD',)),
                            ),
                            _MenuItem(
                              icon: 'assets/images/Icon-bill.png',
                              title: "Bill\nPayment",
                              onTap: () => Nav.to(BillPaymentList()),
                            ),
                            _MenuItem(
                              icon: 'assets/images/ETC.png',
                              title: "Etc.",
                              onTap: () => Nav.to(EtcList()),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  GapHeight.xl,

                  // Log Transaksi
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Log
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "Log Transaksi",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Chip(
                                label: Text("All"),
                                backgroundColor: Colors.white,
                                shape: StadiumBorder(
                                  side: BorderSide(color: Colors.black26),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // List
                          Expanded(
                            child: ListView.builder(
                              itemCount: 8,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  leading: const CircleAvatar(
                                    backgroundColor: Colors.grey,
                                    backgroundImage: AssetImage(
                                      'assets/images/box.jpg',
                                    ),
                                  ),
                                  title: const Text(
                                    "RM50,00",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: const Text(
                                    "Prepaid Reload\nCelcom Int Monthly Unl",
                                  ),
                                  trailing: const Text("17 October 2024"),
                                  isThreeLine: true,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap; // ✅ lebih aman pakai VoidCallback daripada Function

  const _MenuItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap, // ✅ tambahkan di constructor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
            onTap: onTap,
            child: Image.asset(icon, height: 80)),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
