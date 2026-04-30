import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../data/provider/provider_customer.dart';

class DetailCostumer extends StatefulWidget {
  final int idCustomer;
  final String nama;
  final String noHp;
  final String email;
  final String alamat;

  const DetailCostumer({
    super.key,
    required this.idCustomer,
    required this.nama,
    required this.noHp,
    required this.email,
    required this.alamat,
  });

  @override
  State<DetailCostumer> createState() => _DetailCostumerState();
}

class _DetailCostumerState extends State<DetailCostumer> {
  bool isEditMode = false;

  late TextEditingController namaC;
  late TextEditingController noHpC;
  late TextEditingController emailC;
  late TextEditingController alamatC;

  @override
  void initState() {
    super.initState();
    namaC = TextEditingController(text: widget.nama);
    noHpC = TextEditingController(text: widget.noHp);
    emailC = TextEditingController(text: widget.email);
    alamatC = TextEditingController(text: widget.alamat);
  }

  @override
  void dispose() {
    namaC.dispose();
    noHpC.dispose();
    emailC.dispose();
    alamatC.dispose();
    super.dispose();
  }

  // ================= VALIDASI =================
  bool _isValid() {
    if (namaC.text.isEmpty ||
        noHpC.text.isEmpty ||
        emailC.text.isEmpty ||
        alamatC.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field wajib diisi")),
      );
      return false;
    }

    if (!emailC.text.contains("@")) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Format email tidak valid")),
      );
      return false;
    }
    return true;
  }

  // ================= SAVE =================
  Future<void> _onSave() async {
    if (!_isValid()) return;

    final provider = context.read<ProviderCustomer>();

    await provider.updateCustomer(
      context,
      idCustomer: widget.idCustomer,
      customerName: namaC.text,
      customerTelp: noHpC.text,
      customerEmail: emailC.text,
      customerAddress: alamatC.text,
    );

    setState(() {
      isEditMode = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data pelanggan berhasil diperbarui")),
    );
  }

  // ================= DELETE BOTTOM SHEET =================
  void _showDeleteBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.delete, size: 50, color: primaryColor),
              const SizedBox(height: 16),
              const Text(
                "Hapus Pelanggan?",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: primaryColor),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "Tidak, Jangan",
                        style: TextStyle(color: primaryColor),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        // TODO: sambungkan API delete jika sudah ada
                        Navigator.pop(context);
                        Navigator.pop(context);
                        _showSuccessBottomSheet(context);
                      },
                      child: const Text(
                        "Ya, Hapus",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSuccessBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Pelanggan berhasil dihapus",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Faham",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderCustomer>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Maklumat Pelanggan"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                isEditMode = !isEditMode;
              });
            },
            child: Text(
              isEditMode ? "Batal" : "Edit",
              style: TextStyle(color: primaryColor),
            ),
          ),
          TextButton(
            onPressed: isEditMode ? null : () => _showDeleteBottomSheet(context),
            child: const Text(
              "Hapus",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildField("Nama", Icons.person, namaC),
            _buildField("Nombor Telefon", Icons.phone, noHpC),
            _buildField("Emel", Icons.email, emailC),
            _buildField("Alamat", Icons.home, alamatC, maxLines: 3),

            if (isEditMode) ...[
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed:
                  provider.isLoadingUpdate ? null : () => _onSave(),
                  child: provider.isLoadingUpdate
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                      : const Text(
                    "Simpan Perubahan",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildField(
      String label,
      IconData icon,
      TextEditingController controller, {
        int maxLines = 1,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: !isEditMode,
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
