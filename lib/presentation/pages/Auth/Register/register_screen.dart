import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_asset.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../data/provider/provider_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final addressController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String selectedGender = 'Lelaki';

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    addressController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  /// Date Picker (Tarikh Lahir)
  /// Date Picker (Tarikh Lahir)
  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      dobController.text =
      "${picked.year}-"
          "${picked.month.toString().padLeft(2, '0')}-"
          "${picked.day.toString().padLeft(2, '0')}";
    }
  }


  /// Submit Register
  void _submitRegister() {
    if (!_formKey.currentState!.validate()) return;

    if (dobController.text.isEmpty) {
      _showMessage("Sila pilih tarikh lahir");
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      _showMessage("Kata laluan tidak sepadan");
      return;
    }

    final authProvider = context.read<ProviderAuth>();

    // ===============================
    // ISI DATA KE PROVIDER
    // ===============================
    authProvider.setField("userName", nameController.text);
    authProvider.setField("userBirthdate", dobController.text);
    authProvider.setField(
      "userGender",
      selectedGender == "Lelaki" ? "male" : "female",
    );
    authProvider.setField("userEmail", emailController.text);
    authProvider.setField("userTelp", phoneController.text);
    authProvider.setField("userAddress", addressController.text);
    authProvider.setField("userPassword", passwordController.text);
    authProvider.setField("confirmPassword", confirmPasswordController.text);

    // ===============================
    // PANGGIL API REGISTER
    // ===============================
    authProvider.register(context);
  }


  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.08),

              // Logo
              Center(
                child: Image.asset(
                  AppAsset.imgSplashScreen,
                  width: screenWidth * 0.35,
                ),
              ),

              SizedBox(height: screenHeight * 0.04),

              // Title
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Daftar Akaun Anda",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              _buildTextField(
                "Nama Penuh",
                nameController,
                validator: (v) =>
                v == null || v.isEmpty ? "Nama penuh wajib diisi" : null,
              ),

              SizedBox(height: screenHeight * 0.015),

              /// Tarikh Lahir & Jantina
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: dobController,
                      readOnly: true,
                      onTap: _selectDate,
                      decoration: InputDecoration(
                        hintText: "Tarikh Lahir",
                        suffixIcon: const Icon(
                          Icons.calendar_month_outlined,
                          color: Colors.grey,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                          const BorderSide(color: Colors.black26),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 4,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildGenderOption(
                            Icons.person_outline, "Lelaki", screenWidth),
                        _buildGenderOption(
                            Icons.woman_outlined, "Wanita", screenWidth),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.015),
              _buildTextField(
                "Alamat Emel",
                emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return "Emel wajib diisi";
                  }
                  if (!v.contains('@')) {
                    return "Format emel tidak sah";
                  }
                  return null;
                },
              ),

              SizedBox(height: screenHeight * 0.015),
              _buildTextField(
                "No. Telefon (Hp)",
                phoneController,
                keyboardType: TextInputType.phone,
                validator: (v) =>
                v == null || v.isEmpty ? "No telefon wajib diisi" : null,
              ),

              SizedBox(height: screenHeight * 0.015),
              _buildTextField(
                "Alamat",
                addressController,
                validator: (v) =>
                v == null || v.isEmpty ? "Alamat wajib diisi" : null,
              ),

              SizedBox(height: screenHeight * 0.015),
              _buildTextField(
                "Kata Laluan",
                passwordController,
                isPassword: true,
                validator: (v) =>
                v != null && v.length < 6
                    ? "Minimum 6 karakter"
                    : null,
              ),

              SizedBox(height: screenHeight * 0.015),
              _buildTextField(
                "Pengesahan Kata Laluan",
                confirmPasswordController,
                isPassword: true,
              ),

              SizedBox(height: screenHeight * 0.04),

              /// Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: Consumer<ProviderAuth>(
                  builder: (context, value, child) {
                    return MaterialButton(
                      color: value.isLoadingRegister ? Colors.grey : primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      onPressed: value.isLoadingRegister ? null : _submitRegister,
                      child: Text(
                        "Konfirmasi Emel",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ) ;
                  },
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Anda ahli DataPPK? "),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Klik Sini",
                      style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.05),
              const Text(
                "Versi 1.0.0",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              SizedBox(height: screenHeight * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  /// TextField Helper
  Widget _buildTextField(
      String hint,
      TextEditingController controller, {
        bool isPassword = false,
        TextInputType keyboardType = TextInputType.text,
        String? Function(String?)? validator,
      }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.black26),
        ),
      ),
    );
  }

  /// Gender Option
  Widget _buildGenderOption(
      IconData icon, String label, double screenWidth) {
    bool isSelected = selectedGender == label;
    return GestureDetector(
      onTap: () => setState(() => selectedGender = label),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? primaryColor : Colors.transparent,
              border: Border.all(
                  color: isSelected ? primaryColor : Colors.black12),
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black26,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? primaryColor : Colors.black54,
              fontWeight:
              isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
