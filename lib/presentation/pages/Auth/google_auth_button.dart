import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/provider/provider_auth.dart';
import '../../../data/provider/provider_google_auth.dart';

class GoogleSignInButton extends StatelessWidget {
  final Function(String email) onSuccess;
  final VoidCallback? onFailed;

  const GoogleSignInButton({
    super.key,
    required this.onSuccess,
    this.onFailed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
        side: const BorderSide(color: Colors.black26),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onPressed: () async {
        final result = await GoogleAuthService().signInForValidation();

        if (result.isValid) {
          // Hanya jalankan jika Google Sign-In sukses mendapatkan email & nama
          onSuccess(result.email ?? "");
          context.read<ProviderAuth>().Loginemail(
            context,
            result.email ?? "",
            result.username ?? "",
            'login',
          );
        } else {
          // Jika gagal (User cancel atau SHA-1 tidak cocok), tampilkan pesan error
          if (result.errorMessage != null && !result.errorMessage!.contains("cancel")) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Google Sign-In Error: ${result.errorMessage}")),
            );
          }
          if (onFailed != null) onFailed!();
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/Icons/google-logo-png-29546.png',
            height: 20,
          ),
          const SizedBox(width: 12),
          const Text(
            "Daftar masuk dengan Google",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
