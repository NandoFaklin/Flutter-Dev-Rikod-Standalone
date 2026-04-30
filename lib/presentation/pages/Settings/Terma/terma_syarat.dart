import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rikod_dev/core/utilis/notification_utils.dart';

import '../../../../data/provider/provider_auth.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderAuth>(context);

    // Panggil API jika belum ada data
    if (provider.termConditionResponse == null && !provider.istermLoading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        provider.getTermCondition(context);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Terma & Syarat"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: provider.istermLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.termConditionResponse == null ||
          provider.termConditionResponse!.data!.isEmpty
          ? const Center(
        child: Text(
          "Tidak ada data Terma & Syarat.",
          textAlign: TextAlign.center,
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset(
                "assets/images/logo-pink.png",
                height: 180,
              ),
              const SizedBox(height: 20),
              // Loop untuk menampilkan semua Term & Conditions
              ...provider.termConditionResponse!.data!
                  .map(
                    (term) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Term #${term.idTermConditions}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      term.termConditions ?? "",
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              )
                  .toList(),
            ],
          ),
        ),
      ),
    );
  }
}
