import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/model/rikod/req_cart.dart';
import 'package:rikod_dev/presentation/pages/Rikod/Renewal/sah_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utilis/custom_drawer.dart';
import '../../../../data/provider/provider_payment.dart';
import '../../../../data/provider/provider_rikod.dart';
import '../../Home/costum_button_nav.dart';


class RenewalRikod extends StatefulWidget {
  const RenewalRikod({super.key});

  @override
  State<RenewalRikod> createState() => _RenewalRikodState();
}

class _RenewalRikodState extends State<RenewalRikod> {
  int selectedIndex = 0;


  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<ProviderPayment>(context, listen: false).getPackages(context);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final providerPayment = Provider.of<ProviderPayment>(context);

    final packageList = providerPayment.resGetPackages?.data ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const CustomDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Custom AppBar
              Container(
                height: 70,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xffb07dd7), const Color(0xff77378f)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                        onTap: () {
                          // Nav.toAll(CustomNavBarDemo());
                        },
                        child: Image.asset(
                            "assets/images/Logout.png", height: 40)),
                    const SizedBox(width: 10),
                    Image.asset("assets/images/ic rekod.png", height: 40),
                    Spacer(),
                    Builder(
                      builder: (context) =>
                          InkWell(
                            onTap: () {
                              Scaffold.of(context).openEndDrawer();
                            },
                            child: Image.asset(
                              "assets/images/setting.png",
                              height: 40,
                            ),
                          ),
                    ),



                  ],
                ),
              ),
              SizedBox(height: 30,),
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
                  "Pakej anda sudah luput. Sila pilih pakej baharu",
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
                          Nav.to(SahPage(item: item,));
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
                                      item.description
                                          ?.replaceAll('[', '')
                                          .replaceAll(']', '')
                                          .replaceAll('"', '')
                                          .replaceAll('\\', '') ??
                                          "-",
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black87,
                                      ),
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

            ],
          ),
        ),
      ),
    );
  }



}
