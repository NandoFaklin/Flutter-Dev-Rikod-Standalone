// lib/screens/payment_webview.dart
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class PaymentWebView extends StatefulWidget {
  final String url;
  const PaymentWebView({super.key, required this.url});

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  double progress = 0;
  bool showResultPage = false;
  String resultStatus = ""; // success / failed

  void handleResult(String status) {
    setState(() {
      showResultPage = true;
      resultStatus = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showResultPage) {
      // Halaman result sebelum close
      return Scaffold(
        appBar: AppBar(
          title: const Text("Hasil Pembayaran"),
          backgroundColor: primaryColor,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                resultStatus == "success" ? Icons.check_circle : Icons.error,
                color: resultStatus == "success" ? Colors.green : Colors.red,
                size: 100,
              ),
              const SizedBox(height: 20),
              Text(
                resultStatus == "success"
                    ? "Pembayaran Berhasil"
                    : "Pembayaran Gagal",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, resultStatus),
                child: const Text("Tutup"),
              ),
            ],
          ),
        ),
      );
    }

    // Halaman WebView
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          if (progress < 1.0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    value: progress,
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(widget.url)),
            initialOptions: InAppWebViewGroupOptions(
              crossPlatform: InAppWebViewOptions(
                javaScriptEnabled: true,
                useOnLoadResource: true,
                mediaPlaybackRequiresUserGesture: false,
                useShouldOverrideUrlLoading: true,
              ),
              android: AndroidInAppWebViewOptions(
                domStorageEnabled: true,
                useHybridComposition: true,
              ),
            ),
            onProgressChanged: (controller, progressValue) {
              setState(() {
                progress = progressValue / 100;
              });
            },
            onConsoleMessage: (controller, consoleMessage) {
              final message = consoleMessage.message.toLowerCase();
              if (message.contains("success")) {
                handleResult("success");
              } else if (message.contains("failed")) {
                handleResult("failed");
              } else if (message.contains("closed")) {
                Navigator.pop(context, "closed");
              }
            },
            onLoadStop: (controller, url) {
              final urlString = url.toString().toLowerCase();
              if (urlString.contains("success")) {
                handleResult("success");
              } else if (urlString.contains("failed")) {
                handleResult("failed");
              }
            },
            onLoadError: (controller, url, code, message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Gagal memuat halaman: $message"),
                  backgroundColor: Colors.pink,
                  duration: const Duration(seconds: 3),
                ),
              );
            },
          ),
          if (progress < 1.0)
            Center(
              child: CircularProgressIndicator(
                color: primaryColor,
              ),
            ),
        ],
      ),
    );
  }
}
