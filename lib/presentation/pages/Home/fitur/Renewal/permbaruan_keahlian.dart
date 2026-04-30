import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/core/utilis/pink_button.dart';
import 'package:rikod_dev/core/utilis/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/utilis/notification_utils.dart';
import '../../../../../data/provider/provider_renewal.dart';
import '../../costum_button_nav.dart';

class MembershipRenewalScreen extends StatefulWidget {
  final bool? status; // opsional

  const MembershipRenewalScreen({
    super.key,
    this.status, // default null
  });

  @override
  State<MembershipRenewalScreen> createState() => _MembershipRenewalScreenState();
}

class _MembershipRenewalScreenState extends State<MembershipRenewalScreen> {
  final String logoAssetPath =
      'assets/images/WHITE BACKGROUND MALAY VERSION 28-8-24 (1).png';

  @override
  void initState() {
    super.initState();
    // Ambil detail renewal ketika layar dibuka
    Future.microtask(() {
      Provider.of<ProviderRenewal>(context, listen: false)
          .detailRenewal(context);
    });
    // Cek apakah perlu tampilkan pop up gagal
    Future.delayed(Duration(milliseconds: 300), () {
      if (widget.status == false) {
        _showPaymentFailedPopup();
      }
    });
  }

  void _showPaymentFailedPopup() {
    NotificationUtils.showDialogError(
      context,
          () => Navigator.pop(context),
      widget: Text('Transaksi tidak berjaya. Sila cuba lagi.', textAlign: TextAlign.center),
    );
  }


  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Consumer<ProviderRenewal>(
        builder: (context, provider, _) {
          if (provider.isLoadingDetail) {
            return const GlobalLoading();
          }

          final detail = provider.detailRenewalResponse?.data;

          // Jika belum ada data
          if (detail == null) {
            return const Center(child: Text("Tidak ada data pembaharuan."));
          }

          return _buildBody(context, textTheme, detail);
        },
      ),
      bottomNavigationBar: Consumer<ProviderRenewal>(
        builder: (context, provider, _) {
          final isLoading = provider.isLoadingPost;

          return Padding(
            padding: const EdgeInsets.all(15),
            child: SizedBox(
              height: 50,
              child: CustomButton(
                text: isLoading ? 'Loading...' : 'Pembayaran',
                onPressed: isLoading
                    ? () {}
                    : () async {
                  await provider.postRenewal(context);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  /// AppBar
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Nav.toAll(CustomNavBarDemo()),
      ),
      title: const Text(
        "Pembaharuan Keahlian",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
    );
  }

  /// Body utama dengan data dinamis dari API
  Widget _buildBody(
      BuildContext context, TextTheme textTheme, dynamic detail) {
    final package = detail.renewalPackage;
    final membership = detail.membership;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Image.asset(
                logoAssetPath,
                height: 180.0,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // Informasi Membership
          Text(
            "Status Keahlian",
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            membership.isExpired
                ? "Akaun anda telah tamat pada ${membership.expiredDate}"
                : "Akaun aktif hingga ${membership.expiredDate}",
            style: textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 16.0),

          Text(
            "Pakej Pembaharuan",
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            "${package.name} (${package.duration} bulan)",
            style: textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 16.0),

          // Term & Syarat
          Text(
            "Terma & Syarat",
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            "Keahlian DataPPK hendaklah diperbaharui setiap tahun. Caj pembaharuan adalah ${package.currency}${package.price}",
            style: textTheme.bodyMedium?.copyWith(height: 1.5),
          ),

          const Spacer(),

          // Detail harga
          _buildPriceRow(
            context,
            label: "Perkara",
            amount: "${package.currency}${package.price.toStringAsFixed(2)}",
            labelStyle: textTheme.bodyLarge,
            amountStyle:
            textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6.0),
          _buildPriceRow(
            context,
            label: "Cukai",
            amount: "RM0.00",
            labelStyle: textTheme.bodyLarge,
            amountStyle:
            textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6.0),
          const Divider(color: Colors.grey, thickness: 1),
          const SizedBox(height: 6.0),
          _buildPriceRow(
            context,
            label: "Jumlah :",
            amount: "${package.currency}${package.price.toStringAsFixed(2)}",
            labelStyle:
            textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            amountStyle:
            textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10.0),
        ],
      ),
    );
  }

  /// Helper Baris Harga
  Widget _buildPriceRow(
      BuildContext context, {
        required String label,
        required String amount,
        TextStyle? labelStyle,
        TextStyle? amountStyle,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(amount, style: amountStyle),
      ],
    );
  }
}
