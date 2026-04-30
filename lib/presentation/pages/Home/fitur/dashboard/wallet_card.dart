import 'package:flutter/material.dart';

import '../../../../../core/constants/app_color.dart';

class WalletCard extends StatelessWidget {
  final String balance;
  final VoidCallback? onTopUp;

  const WalletCard({
    super.key,
    required this.balance,
    this.onTopUp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: greyColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, const Color(0xFF8e24aa)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_wallet,
                      color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Dompet saya :",
                            style: TextStyle(color: Colors.white70)),
                        Text(
                          balance,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 3),
          GestureDetector(
            onTap: onTopUp,
            child: Row(
              children: [
                Image.asset('assets/images/Plus.png', width: 40),
                const SizedBox(width: 4),
                const Text(
                  "Top Up",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(width: 3),
        ],
      ),
    );
  }
}
