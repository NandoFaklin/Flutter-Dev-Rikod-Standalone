import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../SebutHarga/sebut_harga.dart';
import 'detail_partial.dart';
import 'detail_unpaid.dart';

class InvoicePartialPage extends StatelessWidget {
  const InvoicePartialPage({super.key});

  @override
  Widget build(BuildContext context) {


    final invoices = [
      {
        "date": "09-07-2025",
        "id": "#RYS-00100124",
        "customer": "customer 1",
        "detail": "Barang Dibeli : 2 Buah (1 Produk)",
        "price": "RM180.00"
      },
      {
        "date": "09-07-2025",
        "id": "#RYS-00100122",
        "customer": "Default",
        "detail": "Barang Dibeli : 1 Buah (1 Produk)",
        "price": "RM70.00"
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          /// Search & Filter
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Cari",
                      prefixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade200,
                    foregroundColor: Colors.black87,
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list),
                  label: const Text("Filter"),
                )
              ],
            ),
          ),

          /// List Invoice
          Expanded(
            child: ListView.builder(
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final item = invoices[index];
                return InkWell(
                  onTap: () {
                    Nav.to(InvoiceDetailPartialPage());
                  },
                  child: InvoiceCard(
                    date: item["date"]!,
                    id: item["id"]!,
                    customer: item["customer"]!,
                    detail: item["detail"]!,
                    price: item["price"]!,
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      /// Floating Button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => Nav.to(SebutHargaList()),
        label: const Text("Buat Sebuah Inbois"),
      ),
    );

  }

}


/// Reusable Invoice Card
class InvoiceCard extends StatelessWidget {
  final String date;
  final String id;
  final String customer;
  final String detail;
  final String price;

  const InvoiceCard({
    super.key,
    required this.date,
    required this.id,
    required this.customer,
    required this.detail,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Gambar
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/man_236832.png',
                    width: 80,
                    height: 80,
                    fit: BoxFit.contain, // biar utuh
                  ),
                ),
                const SizedBox(width: 12),

                /// Teks
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const SizedBox(height: 4),
                      Text(detail),
                      const SizedBox(height: 4),
                      Text(
                        price,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$date  $id",
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: ungumudaColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child:  Text("INVOICE", style: TextStyle(color: secondColor , fontSize: 12)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
