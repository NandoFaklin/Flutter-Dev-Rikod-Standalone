import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Invoice/pembayaran_invocie.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/utilis/pdf.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/model/rikod/res_get_pdf_history.dart';

class ButrianInvoice extends StatefulWidget {
  final String id;
  final String category;
  const ButrianInvoice({super.key, required this.id, required this.category});

  @override
  State<ButrianInvoice> createState() => _ButrianInvoiceState();
}

class _ButrianInvoiceState extends State<ButrianInvoice> {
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
    String title = "";

    switch (widget.category) {
      case 'COMPLETED':
        title = "Resit";
        break;
      case 'INVOICE':
        title = "Invoice ";
        break;
      case 'QUOTATION':
        title = "Sebut Harga ";
        break;
      default:
        title = "title";
    }

    final prov = Provider.of<ProviderRikod>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Butiran ${title}", style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar:  prov.isLoadingDetail ? null // ✅ Loading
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
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "RM${data?.data.first.totalPrice ?? ""}",
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ],
                );
              },
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: prov.isLoadingPdf
                        ? null
                        : () {
                            prov.getPdf(
                              context,
                              prov
                                      .detailTransactionResponse
                                      ?.data
                                      .first
                                      .idTransaction
                                      .toString() ??
                                  "",
                            );
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(20),
                                ),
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
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      ListTile(
                                        leading: const Icon(Icons.download),
                                        title: const Text("Download PDF"),
                                        onTap: () async {
                                          Navigator.pop(context);
                                          final file = await prov.downloadPdf(
                                            context,
                                          );
                                          if (file != null) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "PDF berjaya dimuat turun: ${file.path}",
                                                ),
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  "Gagal muat turun PDF",
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                      ListTile(
                                        leading: const Icon(Icons.share),
                                        title: const Text("Share PDF"),
                                        onTap: () async {
                                          if (prov.imageSijilBytes == null)
                                            return;

                                          Navigator.pop(context);
                                          final tempFile = await prov
                                              .writePdfTemp(
                                                prov.imageSijilBytes!,
                                              );
                                          await Share.shareXFiles([
                                            XFile(tempFile.path),
                                          ], text: "Sila lihat PDF ini");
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
                    // onPressed: prov.isLoadingPdf ? null : () async {
                    //   await prov.getPdf(context, prov.detailTransactionResponse?.data.first.idTransaction.toString() ?? "");
                    //   if (prov.imageSijilBytes != null) {
                    //     final file = await prov.writePdfTemp(prov.imageSijilBytes!);
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (_) => PDFViewScreen(file: file),
                    //       ),
                    //     );
                    //   } else {
                    //     ScaffoldMessenger.of(context).showSnackBar(
                    //       SnackBar(content: Text("PDF belum tersedia")),
                    //     );
                    //   }
                    // },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: prov.isLoadingPdf
                          ? Colors.grey
                          : secondColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.zero,
                      ),
                    ),
                    child: const Text(
                      "Muat Turun PDF",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Expanded(
                  child: Consumer<ProviderRikod>(
                    builder: (context, provider, child) {
                      final detailTransaction =
                          provider.detailTransactionResponse?.data.isNotEmpty ==
                              true
                          ? provider.detailTransactionResponse!.data.first
                          : null;

                      final paymentMethod =
                          (detailTransaction?.detailPayment.isNotEmpty ?? false)
                          ? detailTransaction!
                                    .detailPayment
                                    .first
                                    .paymentMethod ??
                                "CASH"
                          : "CASH";

                      return ElevatedButton(
                        onPressed:
                            provider.isLoadingUpdate ||
                                detailTransaction == null
                            ? null
                            : () {
                                if (widget.category == 'INVOICE') {
                                  showPaymentMethodDialog(context);
                                } else {
                                  provider.updateTransaction(
                                    context,
                                    idTransaction: detailTransaction
                                        .idTransaction
                                        .toString(),
                                    status: 'INVOICE',
                                    paymentMethod: paymentMethod,
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: provider.isLoadingUpdate
                              ? Colors.grey
                              : primaryColor,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: provider.isLoadingUpdate
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            :  Text( widget.category == 'INVOICE' ? 'Bayar' :
                                "Jana Invois",
                                style: TextStyle(color: Colors.white),
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body:  prov.isLoadingDetail ? const Center(child: GlobalLoading()) // ✅ Loading
          : Consumer<ProviderRikod>(
        builder: (context, value, child) {
          final data = value.detailTransactionResponse;
          final customer = data!.data.first.customer;
          final product = data!.data.first.detailTransaksi;
          final detailproduct = data!.data.first.detailTransaksi.first.product;

          return value.isLoadingDetail
              ? GlobalLoading()
              : Padding(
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
                                imageErrorBuilder:
                                    (context, error, stackTrace) {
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
                                Text(
                                  customer?.customerName ?? "",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(customer?.customerTelp ?? ""),
                                Text(
                                  "Barang dibeli: ${product.first.qty ?? "0"}",
                                ),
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
                      Text(
                        "Tarikh Pembelian : ${data.data.first.dateVoid ?? ""}",
                      ),
                      Text(
                        "Kod Pembelian : ${data.data.first.transactionCode ?? ""}",
                      ),
                      const Divider(height: 30),

                      // Produk Dibeli
                      const Text(
                        "Produk Dibeli",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Product dibeli :'),
                          Text(
                            data.data.first.detailTransaksi.first.qty
                                .toString(),
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.arrow_drop_down),
                          ),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          productDetail?.productName ?? "",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          "Jumlah dibeli: ${item.qty ?? "0"}",
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "RM${item.totalItemPrice ?? "0.00"}",
                                          style: TextStyle(color: primaryColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
        },
      ),
    );
  }
}

void showPaymentMethodDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        // Membuat sudut dialog menjadi melengkung
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        // Menghilangkan padding default agar konten bisa mepet ke tepi
        contentPadding: const EdgeInsets.all(24.0),
        content: Consumer<ProviderRikod>(
          builder: (context, provider, child) {
            return Column(
              // Membuat ukuran dialog sesuai dengan isinya
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text(
                  'Pilih Kaedah Pembayaran',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(
                  height: 24,
                ), // Memberi jarak antara judul dan tombol
                // Tombol Pembayaran Langsung
                SizedBox(
                  width: double.infinity, // Membuat tombol selebar dialog
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.wallet, color: Colors.green),
                    label: const Text(
                      'Pembayaran Tunai',
                      style: TextStyle(color: Colors.green),
                    ),
                    onPressed: () {
                      provider.updateTransaction(
                        context,
                        idTransaction: provider.detailTransactionResponse!.data.first.idTransaction.toString(),
                        status: 'COMPLETED',
                        paymentMethod: 'CASH',
                      );
                      // Tambahkan logika untuk pembayaran langsung di sini
                      // Nav.to(PembayaranInvoice()); // Menutup dialog
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: const BorderSide(color: Colors.green, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16), // Jarak antar tombol
                // Tombol Pembayaran Separa
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.call_split, color: Colors.blue),
                    label: const Text(
                      'Pembayaran Online',
                      style: TextStyle(color: Colors.blue),
                    ),
                    onPressed: () {
                      provider.updateTransaction(
                        context,
                         idTransaction: provider.detailTransactionResponse!.data.first.idTransaction.toString(),
                        status: 'COMPLETED',
                        paymentMethod: 'TRANSFER',
                      ); // Menutup dialog
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: const BorderSide(color: Colors.blue, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
