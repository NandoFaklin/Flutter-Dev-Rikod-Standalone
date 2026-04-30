import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_asset.dart';
import '../../../core/constants/app_color.dart';
import '../../../data/provider/provider_auth.dart';
import 'Register/register_screen.dart';
import 'ResetPassword/reset_password.dart';
import 'google_auth_button.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  bool _obscurePassword = true;


  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderAuth>(
      builder: (context, providerAuth, child) {
        final bool loading =
            providerAuth.isLoadingLogin || providerAuth.isLoadingGoogle;

        return Scaffold(
          body: Stack(
            children: [
              _buildContent(context), // <-- isi halaman kamu pindahkan ke method ini

              if (loading) ...[
                const ModalBarrier(
                  dismissible: false,
                  color: Colors.black54,
                ),
                const Center(
                  child: CircularProgressIndicator(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.only(
        top: screenHeight * 0.1,
        bottom: screenHeight * 0.02,
        left: screenWidth * 0.05,
        right: screenWidth * 0.05,
      ),
      child: SingleChildScrollView(
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight * 0.06),
            Center(
              child: Image.asset(
                AppAsset.imgSplashScreen,
                width: screenWidth * 0.4, // logo responsif
              ),
            ),
            SizedBox(height: screenHeight * 0.08),
            Text(
              "Emel :",
              style: const TextStyle(
                  fontWeight: FontWeight.w800, fontSize: 18),
            ),
            SizedBox(height: screenHeight * 0.02),
            TextField(
              controller : phoneController,
              decoration: InputDecoration(
                border: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black26),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                  const BorderSide(color: Colors.black26, width: 1),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Text(
              "Password :",
              style: const TextStyle(
                  fontWeight: FontWeight.w800, fontSize: 18),
            ),
            SizedBox(height: screenHeight * 0.02),
            TextField(
              controller: passwordController,
              obscureText: _obscurePassword, // <-- ini yang buat password jadi tersembunyi
              decoration: InputDecoration(
                border: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black26),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.black26, width: 1),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.04),
            GoogleSignInButton(
              onSuccess: (email) {
                debugPrint("Email Google valid: $email");
              },
              onFailed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Google dibatalkan")),
                );
              },
            ),

            SizedBox(height: screenHeight * 0.04),
            Row(
              children: [
                MaterialButton(
                  height: 48,
                  minWidth: screenWidth * 0.35,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: primaryColor),
                  ),
                  onPressed: () {
                    Nav.to(RegisterPage());
                  },
                  child: Text(
                    "Daftar Baharu",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: primaryColor,
                    ),
                  ),
                ),
                SizedBox(width: screenWidth * 0.04),
                Consumer<ProviderAuth>(
                  builder: (context, providerAuth, child) {
                    final bool loading =
                        providerAuth.isLoadingLogin || providerAuth.isLoadingGoogle;

                    return MaterialButton(
                      height: 48,
                      minWidth: screenWidth * 0.35,
                      color: loading ? Colors.black38 : primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      onPressed: loading
                          ? null
                          : () {
                        providerAuth.Login(
                          context,
                          phoneController.text.trim(),
                          passwordController.text.trim(),
                          'login',
                        );
                      },
                      child: loading
                          ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : Text(
                        "Log Masuk",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),

              ],
            ),
            SizedBox(height: screenHeight * 0.02),
            // const Text(
            //   'Sudah mendaftar sebagai ahli DataPPK? aktifkan aplikasi DataPPK Biz sekarang',
            //   style: TextStyle(fontWeight: FontWeight.w400),
            // ),
            // SizedBox(height: screenHeight * 0.02),
            TextButton(
              onPressed: () {
                Nav.to(ForgotPasswordScreen());
                // CustomPopup.showComingSoon(context);
              },
              child: Text(
                "Lupa Kata Laluan",
                style: TextStyle(
                  fontSize: 18,
                  decoration: TextDecoration.underline,
                  decorationColor: primaryColor,
                  decorationThickness: 2,
                  color: primaryColor,
                ),
              ),
            ),
          ],
        )
      ),
    );
  }

}
