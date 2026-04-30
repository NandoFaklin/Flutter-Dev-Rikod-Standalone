import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Invoice/pembayaran_invocie.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/utilis/global_loading.dart';
import '../../../../core/utilis/pdf.dart';
import '../../../../data/provider/provider_rikod.dart';

class MaklumatResit extends StatefulWidget {
  final String id;
  const MaklumatResit({super.key, required this.id,});

  @override
  State<MaklumatResit> createState() => _MaklumatResitState();
}

class _MaklumatResitState extends State<MaklumatResit> {


  @override
  void initState() {
    super.initState();

    // ✅ Panggil API ambil history berdasarkan category
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProviderRikod>(
        context,
        listen: false,
      ).getDetailTransaction(context, widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ProviderRikod>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Maklumat Resit",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar: prov.isLoadingDetail ? null // ✅ Loading
          :  Container(
        padding: const EdgeInsets.all(8), // jarak dari tepi
        height: 120,
        child: Column(
          children: [
            Consumer<ProviderRikod>(
             builder: (context, value, child) {
               final data = value.detailTransactionResponse;
               return Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   const Text(
                     "Jumlah pembayaran:",
                     style: TextStyle(fontWeight: FontWeight.w600,color: Colors.grey),
                   ),
                   Text(
                     "RM${data?.data.first.totalPrice ?? ""}",
                     style: TextStyle(
                         color: primaryColor,
                         fontWeight: FontWeight.bold,
                         fontSize: 22
                     ),
                   ),
                 ],
               );
             },
            ),
            Spacer(),
            Row(
              children: [
                Consumer<ProviderRikod>(
                  builder: (context, prov, _) {
                    return Expanded(
                      child: ElevatedButton(
                        onPressed: prov.isLoadingUpdate
                            ? null
                            : () {
                          final reasonController = TextEditingController();

                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text("Sebab"),
                              content: TextField(
                                controller: reasonController,
                                maxLines: 3,
                                decoration: const InputDecoration(
                                  hintText: "Nyatakan sebab anda membatalkan jualan",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              actions: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: rdColor,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.zero,
                                    ),
                                  ),
                                  onPressed: () async {
                                    final reason = reasonController.text.trim();
                                    if (reason.isEmpty) {
                                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                                        const SnackBar(
                                          content: Text("Alasan wajib diisi!"),
                                        ),
                                      );
                                      return;
                                    }

                                    // Tutup dialog input dulu
                                    Navigator.pop(dialogContext);

                                    // **Gunakan context widget utama, bukan dialogContext**
                                    final scaffoldContext = context;

                                    // Panggil provider tetap sama
                                    await prov.updateTransaction(
                                      scaffoldContext,
                                      idTransaction: prov.detailTransactionResponse!.data.first.idTransaction.toString(),
                                      status: 'VOID SALES',
                                      paymentMethod: 'CASH',
                                      reasonVoid: reason,
                                    );
                                  },
                                  child: const Text(
                                    "Oke",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: rdColor,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: prov.isLoadingUpdate
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                            : const Text(
                          "Batal Pembelian",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),


                Expanded(
                  child: ElevatedButton(
                    onPressed:  prov.isLoadingPdf ? null : () {
                      prov.getPdf(context, prov.detailTransactionResponse?.data.first.idTransaction.toString() ?? "");
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        builder: (context) {
                          return Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  "Pilih Tindakan",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                const SizedBox(height: 20),
                                ListTile(
                                  leading: const Icon(Icons.download),
                                  title: const Text("Download PDF"),
                                  onTap: () async {
                                    Navigator.pop(context);
                                    final file = await prov.downloadPdf(context);
                                    if (file != null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content:
                                            Text("PDF berjaya dimuat turun: ${file.path}")),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text("Gagal muat turun PDF")),
                                      );
                                    }
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.share),
                                  title: const Text("Share PDF"),
                                  onTap: () async {
                                    if (prov.imageSijilBytes == null) return;

                                    Navigator.pop(context);
                                    final tempFile = await prov.writePdfTemp(prov.imageSijilBytes!);
                                    await Share.shareXFiles(
                                      [XFile(tempFile.path)],
                                      text: "Sila lihat PDF ini",
                                    );
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.remove_red_eye),
                                  title: const Text("View PDF"),
                                  onTap: () async {
                                    if (prov.imageSijilBytes != null) {
                                      final file = await prov.writePdfTemp(prov.imageSijilBytes!);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => PDFViewScreen(file: file),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("PDF belum tersedia")),
                                      );
                                    }
                                  },
                                ),

                              ],
                            ),
                          );
                        },
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: prov.isLoadingPdf ? Colors.grey : primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.zero,
                      ),
                    ),
                    child: const Text(
                      "Jana Resit",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: prov.isLoadingDetail ? const Center(child: GlobalLoading()) // ✅ Loading
          : Consumer<ProviderRikod>(
        builder: (context, value, child) {
          final data = value.detailTransactionResponse;
          final customer = data!.data.first.customer;
          final product = data!.data.first.detailTransaksi;
          final detailproduct = data!.data.first.detailTransaksi.first.product;

          return value.isLoadingDetail ? GlobalLoading(): Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Maklumat Pembeli
                const Text(
                  "Maklumat Pembeli",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey[200],
                      child: ClipOval(
                        child: FadeInImage.assetNetwork(
                          placeholder: 'assets/images/man_236832.png',
                          image: customer?.customerImage ?? '',
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          imageErrorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              'assets/images/man_236832.png',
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(customer?.customerName ?? "",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                    backgroundColor: Colors.green.withOpacity(0.2),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                                ),
                                child:  Text(data.data.first.paymentMethod ?? "", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          Text(customer?.customerTelp ?? ""),
                          Text("Barang dibeli: ${product.first.qty ?? "0"}"),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 30),

                // Maklumat Lain
                const Text(
                  "Maklumat Lain",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text("Tarikh Pembelian : ${data.data.first.dateVoid ?? ""}"),
                Text("Kod Pembelian : ${data.data.first.transactionCode ?? ""}"),
                Row(
                  children: [
                    const Text("Status Pembayaran  :"),
                     Text(data.data.first.paymentMethod ?? "",style: TextStyle(color: Colors.green),),
                  ],
                ),
                const Divider(height: 30),

                // Produk Dibeli
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('Product dibeli :'),
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: product.length,
                    itemBuilder: (context, index) {
                      final item = product[index];
                      final productDetail = item.product;
                  
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              productDetail?.productImage ?? '',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/images/box.jpg',
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productDetail?.productName ?? "",
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Text("Jumlah dibeli: ${item.qty ?? "0"}"),
                                  const SizedBox(height: 2),
                                  Text("RM${item.totalItemPrice ?? "0.00"}", style: TextStyle(color: primaryColor)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Total

              ],
            ),
          );
        },

      ),
    );



  }
}


