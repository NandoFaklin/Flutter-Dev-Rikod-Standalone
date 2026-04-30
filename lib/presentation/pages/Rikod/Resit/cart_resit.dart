import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Resit/resit_akhir.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/card_product.dart';
import '../../../../data/model/rikod/req_cart.dart';
import '../../../../data/provider/provider_rikod.dart';


class CartResitPage extends StatelessWidget {
  final type;
  const CartResitPage({super.key,required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bakul Anda",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<ProviderRikod>(
              builder: (context, provider, child) {
                if (provider.cart.isEmpty) {
                  return const Center(child: Text("Tiada produk dalam bakul"));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: provider.cart.length,
                  itemBuilder: (context, index) {
                    final item = provider.cart[index];
                    return ProductCard(
                      title: item.name,
                      imagePath: item.imageUrl,
                      price: "RM${item.price}",
                      total: "RM${(item.price * item.count).toStringAsFixed(2)}",
                      count: item.count,
                      onAdd: () {
                        provider.addToCart(CartItem(
                          id: item.id,
                          name: item.name,
                          imageUrl: item.imageUrl,
                          price: item.price,
                          count: item.count + 1,
                        ));
                      },
                      onRemove: () {
                        provider.removeFromCart(item.id);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar:  SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Consumer<ProviderRikod>(
            builder: (context, provider, child) {
              final subtotal = provider.totalPrice;
              return Column(
                mainAxisSize: MainAxisSize.min, // penting!
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Jumlah kecil :"),
                      Text("RM${subtotal.toStringAsFixed(2)}", style: TextStyle(color: primaryColor)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Diskaun :"),
                      GestureDetector(
                        onTap: () async {
                          final controller = TextEditingController(
                            text: provider.discountAmount.toStringAsFixed(2),
                          );

                          final result = await showDialog<String>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Masukkan Diskaun (RM)"),
                              content: TextField(
                                controller: controller,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(hintText: "0.00"),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Batal"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, controller.text),
                                  child: const Text("Simpan"),
                                ),
                              ],
                            ),
                          );

                          if (result != null && result.isNotEmpty) {
                            final discount = double.tryParse(result) ?? 0.0;
                            provider.setDiscount(discount);

                            // Optional: simpan ke lokal
                            // final prefs = await SharedPreferences.getInstance();
                            // prefs.setDouble('cart_discount', discount);
                          }
                        },
                        child: Container(
                          width: 100,
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "RM${provider.discountAmount.toStringAsFixed(2)}",
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Jumlah Keseluruhan :",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        "RM${provider.totalPriceWithDiscount.toStringAsFixed(2)}",
                        style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      final provider = Provider.of<ProviderRikod>(context, listen: false);

                      if (provider.cart.isEmpty) {
                        // Tampilkan Snackbar
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(
                              "Bakul kosong! Tambahkan produk terlebih dahulu.",
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: primaryColor,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                        return; // Stop navigasi
                      }

                      // Jika cart ada, lanjut ke halaman berikutnya
                      Nav.to(ResitAkhirPage(type: type));
                    },
                    child: const Text(
                      "TERUSKAN",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  )

                ],
              );
            },
          ),
        ),
      ),
    );
  }

}
