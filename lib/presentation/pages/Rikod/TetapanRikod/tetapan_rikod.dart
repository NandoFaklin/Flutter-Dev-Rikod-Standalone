import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../../../../data/data_source/data_global.dart';
import '../../../../data/provider/provider_payment.dart';
import '../../../../data/provider/provider_rikod.dart';
import '../../../../presentation/pages/Auth/Register/succes_boarding1.dart';

class TetapanRikod extends StatefulWidget {
  const TetapanRikod({super.key,});

  @override
  State<TetapanRikod> createState() => _TetapanRikodState();
}

class _TetapanRikodState extends State<TetapanRikod> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Ambil paket dari API
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProviderPayment>(context, listen: false).getPackages(context);
      context.read<ProviderRikod>().fetchCheckPackage(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final providerPayment = Provider.of<ProviderPayment>(context);
    final myPackageId = context
        .watch<ProviderRikod>()
        .checkPackageResponse
        ?.data
        ?.package
        ?.id;

    final packageList = providerPayment.resGetPackages?.data ?? [];

    final filteredPackageList = packageList.where((item) {
      return myPackageId == null || item.id != myPackageId;
    }).toList();


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: () => Nav.toAll(RekodDashboard()), icon: Icon(CupertinoIcons.back)),
        backgroundColor: Color(0xFFB2EBF2),
        title: Text('Tetapan Rikod'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          SizedBox(height: 30,),
          Consumer<ProviderRikod>(
            builder: (context, providerRikod, child) {
              final package = providerRikod
                  .checkPackageResponse
                  ?.data
                  ?.package;

              return Container(
                width: double.infinity,
                color: primaryColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 10),
                  child: Column(
                    children: [
                      const Text(
                        'Pakej Saya',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Loading state
                      if (providerRikod.isLoadingCheckPackage)
                        const CircularProgressIndicator(color: Colors.white)

                      // Data tersedia
                      else if (package != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              package.name,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 20,fontWeight: FontWeight.w600,),
                            ),
                            SizedBox(width: 20,),
                            SizedBox(
                              width : 180,
                              child: Text(
                                package.description.isNotEmpty
                                    ? package.description
                                    .join(", ")
                                    .replaceAll("/", "\n")
                                    : "-",
                                softWrap: true,
                                overflow: TextOverflow.visible,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),


                            ),
                          ],
                        )

                      // Fallback
                      else
                        const Text(
                          "-",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 30,),
          Center(child: Text('Naik- Taraf Pakej',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),)),
          SizedBox(height: 30,),

          // Loading indicator jika paket belum siap
          if (providerPayment.isLoadingPackages)
            const Expanded(
              child: Center(child: CircularProgressIndicator()),
            )
          else
          // List paket
            Expanded(
              child: ListView.builder(
                itemCount: filteredPackageList.length,
                itemBuilder: (context, index) {
                  final item = filteredPackageList[index];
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
                            color: isSelected ? primaryColor : Colors.grey.shade300,
                            width: 1.5,
                          ),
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
                                    color: isSelected ? primaryColor : Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.description != null && item.description!.isNotEmpty
                                      ? item.description!
                                      .replaceAll('[', '')
                                      .replaceAll(']', '')
                                      .replaceAll('"', '')
                                      .replaceAll('/', '\n')
                                      : "-",
                                  style: const TextStyle(
                                      fontSize: 13, color: Colors.black87),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.pricePaket != null
                                      ? "RM${item.pricePaket}"
                                      : "Percuma",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? primaryColor : Colors.black,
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

                      final selectedPackage = filteredPackageList[selectedIndex]; // ✅ BENAR
                      final email = dataGlobal.user?.userEmail ?? "";
                      final idPackage = selectedPackage.id.toString();

                      await providerPayment.createPayment(context, email, idPackage,'rikod');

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










