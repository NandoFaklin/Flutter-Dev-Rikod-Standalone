import 'package:flutter/material.dart';

import '../constants/app_color.dart';
// 🔹 Widget khusus bottom bar

class CheckoutBottomBar extends StatelessWidget {
  final int itemCount;
  final double totalPrice;
  final VoidCallback onCheckout;

  const CheckoutBottomBar({
    super.key,
    required this.itemCount,
    required this.totalPrice,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        color: ungumudaColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🔹 Ringkasan Keranjang
          Expanded(
            child: CartSummaryCard(
              itemCount: itemCount,
              totalPrice: totalPrice,
            ),
          ),
          const SizedBox(width: 10),
          // 🔹 Tombol Checkout
          CheckoutButton(
            onTap: () {
              if (itemCount == 0) {
                // Tampilkan snackbar jika keranjang kosong
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Troli kosong! Sila tambah item terlebih dahulu."),
                  ),
                );
              } else {
                // Jalankan callback jika ada item
                onCheckout();
              }
            },
          ),
        ],
      ),
    );
  }
}

// 🔹 Ringkasan keranjang (jumlah barang & harga)
class CartSummaryCard extends StatelessWidget {
  final int itemCount;
  final double totalPrice;

  const CartSummaryCard({
    super.key,
    required this.itemCount,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [const Color(0xffb07dd7), const Color(0xff77378f)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset('assets/images/bag.png'),
          _InfoColumn(title: "Jumlah Barang", value: "$itemCount"),
          _InfoColumn(title: "Jumlah Harga", value: "RM ${totalPrice.toStringAsFixed(2)}"),
        ],
      ),
    );
  }
}

// 🔹 Kolom teks kecil
class _InfoColumn extends StatelessWidget {
  final String title;
  final String value;

  const _InfoColumn({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 12)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// 🔹 Tombol checkout
class CheckoutButton extends StatelessWidget {
  final VoidCallback onTap;

  const CheckoutButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Image.asset('assets/images/LogIN.png',color: primaryColor,),
          const SizedBox(width: 10),
          const Text(
            'Teruskan',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
