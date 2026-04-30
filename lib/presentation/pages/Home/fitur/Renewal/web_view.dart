import 'dart:async';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Home/fitur/Renewal/permbaruan_keahlian.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:rikod_dev/presentation/pages/Rikod/rekod_dashboard.dart';

import '../../costum_button_nav.dart';

class PaymentRenewal extends StatefulWidget {
  final String url;
  final String title;

  const PaymentRenewal({super.key, required this.url, this.title = 'Pembayaran'});

  @override
  State<PaymentRenewal> createState() => _PaymentRenewalState();
}

class _PaymentRenewalState extends State<PaymentRenewal> {
  InAppWebViewController? webViewController;
  double progress = 0;
  String appBarTitle = '';


  @override
  void initState() {
    super.initState();
    appBarTitle = widget.title; // default
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3.0),
          child: progress < 1.0
              ? LinearProgressIndicator(value: progress)
              : const SizedBox.shrink(),
        ),
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(widget.url)),
        initialOptions: InAppWebViewGroupOptions(
          crossPlatform: InAppWebViewOptions(
            javaScriptEnabled: true,
            useOnDownloadStart: true,
          ),
        ),
        onWebViewCreated: (controller) {
          webViewController = controller;
        },
        onTitleChanged: (controller, title) {
          print("Title changed: $title");

          if (title != null && title.contains("Payment Successful")) {
            setState(() {
              appBarTitle = "Pembayaran Berhasil, WebView ditutup dalam 4 detik...";
            });

            Future.delayed(const Duration(seconds: 4), () {
              if (mounted) Nav.toAll(RekodDashboard());
            });
          } else if (title != null && title.contains("Payment Failed")) {
            setState(() {
              appBarTitle = "Pembayaran Gagal, WebView ditutup dalam 4 detik...";
            });

            Future.delayed(const Duration(seconds: 4), () {
              if (mounted) Nav.toAll(MembershipRenewalScreen(status: false));
            });
          }
        },

        onConsoleMessage: (controller, consoleMessage) {
          // Print console log dari halaman web
          print("WebView console: ${consoleMessage.message}");

          // Jika ada log tertentu, misal "Payment Success"
          if (consoleMessage.message.contains("Payment Success")) {
            // Tutup WebView otomatis setelah 5 detik
            setState(() {
              appBarTitle = "WebView akan ditutup dalam 5 saat.";
            });
            Timer(const Duration(seconds: 5), () {
              if (mounted) Nav.toAll(RekodDashboard());
            });
          } else if (consoleMessage.message.contains("Payment Failed")) {
            // Tutup WebView otomatis setelah 5 detik
            setState(() {
              appBarTitle = "WebView akan ditutup dalam 5 saat.";
            });
            Timer(const Duration(seconds: 5), () {
              if (mounted) Nav.toAll(RekodDashboard());
            });
          }
        },
        onProgressChanged: (controller, p) {
          setState(() {
            progress = p / 100;
          });
        },
      ),
    );
  }
}
