import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/provider/provider_payment.dart';
import '../../../../presentation/pages/Auth/Register/succes_boarding1.dart';

class PilihanPakejPage extends StatefulWidget {
  final String type;
  const PilihanPakejPage({super.key, required this.type});

  @override
  State<PilihanPakejPage> createState() => _PilihanPakejPageState();
}

class _PilihanPakejPageState extends State<PilihanPakejPage> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Ambil paket dari API
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProviderPayment>(context, listen: false).getPackages(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final providerPayment = Provider.of<ProviderPayment>(context);

    final packageList = providerPayment.resGetPackages?.data ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/logoapp.png',
                  width: 50,
                ),
                SizedBox(width: 10,),
                Text(
                  "Pilihan Pakej Aplikasi",
                  style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Text(
              "Senarai Pakej",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Text(
              "Tekan tanda panah pada pakej untuk melihat detail pakej & tekan pakej untuk memilih pakej",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 8),

          // Loading indicator jika paket belum siap
          if (providerPayment.isLoadingPackages)
            const Expanded(
              child: Center(child: CircularProgressIndicator()),
            )
          else
          // List paket
            Expanded(
              child: ListView.builder(
                itemCount: packageList.length,
                itemBuilder: (context, index) {
                  final item = packageList[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.pink[50] : Colors.grey[100],
                        border: Border(
                          bottom: BorderSide(
                              color: isSelected
                                  ? primaryColor
                                  : Colors.grey.shade300,
                              width: 1.5),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name ?? "",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color:
                                    isSelected ? primaryColor : Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.description != null && item.description!.isNotEmpty
                                      ? item.description!
                                      .replaceAll('[', '')
                                      .replaceAll(']', '')
                                      .replaceAll('"', '')
                                      .replaceAll(' / ', '\n')
                                      .replaceAll('/', '\n')
                                      : "-",
                                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.pricePaket != null
                                      ? "RM${item.pricePaket}"
                                      : "Percuma",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color:
                                    isSelected ? primaryColor : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

          // Tombol lanjut
          Consumer<ProviderPayment>(
            builder: (context, value, child) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: value.isLoadingCreatePayment ? Colors.grey : primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: value.isLoadingCreatePayment ? null : () async {
                      if (packageList.isEmpty) return;

                      final selectedPackage = packageList[selectedIndex];
                      final email = dataGlobal.loginData?.data?.user?.userEmail ?? "";
                      final idPackage = selectedPackage.id.toString();

                      await providerPayment.createPayment(context, email, idPackage,'register');

                    },
                    child: const Text(
                      "Selanjutnya",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}










