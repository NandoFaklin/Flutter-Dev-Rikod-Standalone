import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/no_data.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Resit/maklumat_resit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utilis/pdf.dart';
import '../../../../data/provider/provider_rikod.dart';

class InvoidSalesPage extends StatefulWidget {
  const InvoidSalesPage({super.key,}); // ✅ wajib

  @override
  State<InvoidSalesPage> createState() => _InvoidSalesPageState();
}

class _InvoidSalesPageState extends State<InvoidSalesPage> {
  @override
  void initState() {
    super.initState();
    // ✅ Panggil API berdasarkan category yang dikirim
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProviderRikod>(context, listen: false)
          .getPdfHistory(context, 'VOID SALES');
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ProviderRikod>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Rekod Void Sales", style: const TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        leading: GestureDetector(
          onTap: () => Nav.back(),
          child: Image.asset('assets/images/Logout.png'),
        ),
      ),

      body: prov.isLoadingPdfHistory
          ? const Center(child: GlobalLoading()) // ✅ Loading
          : prov.pdfHistoryResponse == null ||
          prov.pdfHistoryResponse?.data == null ||
          prov.pdfHistoryResponse!.data!.isEmpty
          ? const NoData() // ✅ Kosong
          : ListView.builder(
        itemCount: prov.pdfHistoryResponse!.data!.length,
        itemBuilder: (context, index) {
          final record = prov.pdfHistoryResponse!.data![index];

          return GestureDetector(
            // onTap: prov.isLoadingPdf ? null : () async {
            //   await prov.getPdf(context, record.idTransaction.toString());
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
            child: Container(
              margin:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: prov.isLoadingPdf ? Colors.black12 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${record.dateVoid ?? "-"}   ${record.transactionCode ?? "-"}"),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage:
                        const AssetImage('assets/images/man_236832.png'),
                        radius: 30,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              record.customer?.customerName ?? "Unknown",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text("Barang dibeli: ${record.countProduct ?? "-"}"),
                            const SizedBox(height: 4),
                            Text(
                              "RM${record.totalPrice ?? "0.00"}",
                              style: const TextStyle(
                                color: Colors.pink,
                                fontWeight: FontWeight.bold,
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
        },
      ),
    );
  }
}
