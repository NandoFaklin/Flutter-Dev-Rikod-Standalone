import 'package:flutter/material.dart';

class TambahPembayaranPage extends StatelessWidget {
  const TambahPembayaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Pembayaran"),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Butiran Belanja
            const SectionTitle(title: "Butiran Belanja"),
            const InfoRow(label: "Jumlah Perbelanjaan", value: "RM40.36", color: Colors.black),
            const InfoRow(label: "Telah Dibayar", value: "RM0.00", color: Colors.green),
            const InfoRow(label: "Perlu Dibayar", value: "RM40.36", color: Colors.red),

            const SizedBox(height: 20),

            /// Tambah Pembayaran
            const SectionTitle(title: "Tambah Pembayaran"),

            // Pilih Tanggal
            const CustomDatePicker(),

            const SizedBox(height: 12),

            // Jumlah Dibayar
            const CustomTextField(
              label: "Jumlah Dibayar",
              prefix: "RM",
            ),

            const SizedBox(height: 12),

            // Gambar bukti
            const CustomPicker(label: "Gambar bukti", action: "Pilih Gambar"),

            const SizedBox(height: 12),

            // Tanda tangan
            const CustomPicker(label: "Tandatangan", action: "Tandatangan"),

            const SizedBox(height: 12),

            // Checkbox
            Row(
              children: [
                Checkbox(value: false, onChanged: (v) {}),
                const Expanded(
                  child: Text(
                    "Tidak memerlukan gambar bukti dan tandatangan",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// Kaedah Pembayaran
            const SectionTitle(title: "Kaedah Pembayaran"),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              value: "Tunai",
              items: const [
                DropdownMenuItem(value: "Tunai", child: Text("Tunai")),
                DropdownMenuItem(value: "Bank Transfer", child: Text("Bank Transfer")),
                DropdownMenuItem(value: "E-Wallet", child: Text("E-Wallet")),
              ],
              onChanged: (val) {},
            ),

            const SizedBox(height: 20),

            /// Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Tambahkan Pembayaran",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// WIDGET REUSABLE

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const InfoRow({super.key, required this.label, required this.value, this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final String prefix;
  const CustomTextField({super.key, required this.label, this.prefix = ""});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixText: prefix.isNotEmpty ? "$prefix " : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class CustomPicker extends StatelessWidget {
  final String label;
  final String action;
  const CustomPicker({super.key, required this.label, required this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        TextButton(
          onPressed: () {},
          child: Text(action, style: const TextStyle(color: Colors.pink)),
        ),
      ],
    );
  }
}

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: "Tarikh Bayaran",
        suffixIcon: const Icon(Icons.calendar_today, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onTap: () {
        // TODO: implement date picker
      },
    );
  }
}
