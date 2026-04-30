import 'package:flutter/cupertino.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../data/provider/provider_rikod.dart';
import 'butiran_invocie.dart';

class InvoisPage extends StatefulWidget {
  const InvoisPage({super.key});

  @override
  State<InvoisPage> createState() => _InvoisPageState();
}

class _InvoisPageState extends State<InvoisPage> {
  @override
  void initState() {
    super.initState();

    // ✅ Panggil API ambil history berdasarkan category
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProviderRikod>(
        context,
        listen: false,
      ).getPdfHistory(context, 'INVOICE');
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ProviderRikod>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: () => Nav.toAll(RekodDashboard()), icon: Icon(CupertinoIcons.back)),
        backgroundColor: const Color(0xFFB2EBF2),
        title: Text(
          "Tambah Invois",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),

      body: SafeArea(
        child: prov.isLoadingPdfHistory
            ? const GlobalLoading() // ✅ Loading
            : prov.pdfHistoryResponse?.data == null ||
                  prov.pdfHistoryResponse!.data!.isEmpty
            ? Container(
                width: double.infinity,
                color: primaryColor,
                padding: const EdgeInsets.all(10),
                child: const Row(
                  children: [
                    Icon(Icons.warning, color: Colors.white),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Sila buat sebutharga dahulu untuk menjana invois",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ) // ✅ Jika kosong
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: prov.pdfHistoryResponse!.data!.length,
                itemBuilder: (context, index) {
                  final item = prov.pdfHistoryResponse!.data![index];

                  return GestureDetector(
                    onTap: () {
                      Nav.to(ButrianInvoice(id: item.idTransaction.toString(),category: 'INVOICE',)); // ✅ Kirim ke detail
                    },
                    child: InvoiceCard(
                      date: item.dateVoid ?? "-", // ✅ API data
                      invoiceNumber: item.transactionCode ?? "-",
                      name: item.customer?.customerName ?? "-",
                      detail: "Barang dibeli: ${item.countProduct ?? 0} Item",
                      price: "RM${item.totalPrice ?? '0.00'}",
                      image:
                          item.customer?.customerImage ??
                          "assets/images/man_236832.png", // ✅ tetap pakai asset
                    ),
                  );
                },
              ),
      ),
    );
  }
}

/// ===== Card UI tetap sama seperti sebelumnya ===== ///
class InvoiceCard extends StatelessWidget {
  final String date;
  final String invoiceNumber;
  final String name;
  final String detail;
  final String price;
  final String image;

  const InvoiceCard({
    super.key,
    required this.date,
    required this.invoiceNumber,
    required this.name,
    required this.detail,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$date   $invoiceNumber",
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey[200],
                  child: ClipOval(
                    child: Image.network(
                      image, // URL gambar
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          'assets/images/man_236832.png', // ganti dengan path asset kamu
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      GapHeight.sm,
                      Text(
                        detail,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      GapHeight.sm,
                      Text(
                        price,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
