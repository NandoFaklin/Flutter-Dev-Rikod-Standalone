import 'package:rikod_dev/core/constants/app_asset.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/model/auth/res_tamu.dart';
import 'package:rikod_dev/presentation/pages/Auth/Register/permbayaran_keahlian.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../data/model/auth/res_business.dart';
import '../../../../data/model/auth/res_bussinesactivity.dart';
import '../../../../data/model/auth/res_sub_activity.dart';
import '../../../../data/provider/provider_auth.dart';


class PeniagaTamuPage extends StatefulWidget {
  const PeniagaTamuPage({super.key});

  @override
  State<PeniagaTamuPage> createState() => _PeniagaTamuPageState();
}

class _PeniagaTamuPageState extends State<PeniagaTamuPage> {
  bool isChecked = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ProviderAuth>(context, listen: false);
      provider.getTamuDesa(context);
      provider.fetchSubActivity();
      provider.getBusinessActivity(context);
    });
  }

  OutlineInputBorder buildBorder(bool isError) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(
        color: isError ? Colors.red : Colors.black26,
        width: isError ? 2 : 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Logo
              Image.asset(
                AppAsset.imgprimary, // ganti dengan asset logo kamu
                height: 200,
              ),

              // Card utama
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Adakah anda peniaga tamu/pasar?",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CheckboxListTile(
                      title: const Text("Ya, saya peniaga tamu"),
                      value: isChecked,
                      activeColor: primaryColor,
                      onChanged: (val) {
                        setState(() {
                          isChecked = val ?? false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),

                    ...[ if (isChecked) ...[
                      const SizedBox(height: 15),
                      Text('Jenis Tamu/Pasar'),
                      const SizedBox(height: 5),
                      Consumer<ProviderAuth>(
                        builder: (context, provider, _) {
                          return buildDropdownWithLoading<VillageGuest>(
                            label: "",
                            items: provider.tamuResponse?.data, // ini List<VillageGuest>
                            getValue: (v) => v.id.toString(),  // value unik
                            getLabel: (v) => v.villageGuests,  // teks yang tampil
                            onChanged: (value) {
                              provider.setField("tamuDesa", value ?? "");
                            },
                          );
                        },
                      ),
                    ]else ...[
                      const SizedBox(height: 35),
                      Text('Aktiviti Perniagaan'),
                      const SizedBox(height: 5),
                      Consumer<ProviderAuth>(
                        builder: (context, provider, _) {
                          return buildDropdownWithLoading<BusinessActivity>(
                            label: "",
                            items: provider.businessActivityResponse?.data, // ini List<VillageGuest>
                            getValue: (w) => w.idBusinessActivity.toString(),  // value unik
                            getLabel: (w) => w.businessActivity,  // teks yang tampil
                            onChanged: (value) {
                              provider.setField("businessActivity", value ?? "");
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 15),

                      Text('Jenis Kategori Perniagaan'),
                      const SizedBox(height: 5),
                      Consumer<ProviderAuth>(
                        builder: (context, provider, _) {
                          return buildDropdownWithLoading<SubBusinessActivity>(
                            label: "",
                            items: provider.subActivityResponse?.data, // ini List<VillageGuest>
                            getValue: (e) => e.idSubBusinessActivity.toString(),  // value unik
                            getLabel: (e) => e.subBusinessActivity,  // teks yang tampil
                            onChanged: (value) {
                              provider.setField("subBusinessActivity", value ?? "");
                            },
                          );
                        },
                      ),
                    ]],




                  ],
                ),
              ),

              Spacer(),

              // Tombol bawah
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Kembali",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black
                      ),
                    ),
                  ),
                  GapWidth.md,
                  Consumer<ProviderAuth>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: value.isLoadingRegister ? Colors.grey : primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        onPressed: value.isLoadingRegister ? null : () {
                          value.register(context);
                          // Nav.to(PembayaranKeahlianPage());
                        },
                        child: const Text(
                          "Teruskan",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildDropdownWithLoading<T>({
    required String label,
    required List<T>? items,
    required String Function(T) getValue,
    required String Function(T) getLabel,
    required void Function(String?) onChanged,
    bool isError = false,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: buildBorder(isError),
        enabledBorder: buildBorder(isError),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      items: items == null || items.isEmpty
          ? [const DropdownMenuItem(value: "", child: Text("Memuat..."))]
          : items
          .map((e) => DropdownMenuItem(
        value: getValue(e),
        child: Text(getLabel(e)),
      ))
          .toList(),
      onChanged: (items == null || items.isEmpty) ? null : onChanged,
    );
  }
}
