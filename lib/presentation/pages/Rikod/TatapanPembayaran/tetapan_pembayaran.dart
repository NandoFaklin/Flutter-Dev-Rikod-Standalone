import 'dart:io';
import 'package:rikod_dev/core/network/base_url.dart';
import 'package:rikod_dev/core/utilis/global_loading.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../data/data_source/data_global.dart';

class TetapanPembayaran extends StatefulWidget {
  const TetapanPembayaran({super.key});

  @override
  State<TetapanPembayaran> createState() => _TetapanPembayaranState();
}

class _TetapanPembayaranState extends State<TetapanPembayaran> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController _bankController;
  late TextEditingController _noAkaunController;
  late TextEditingController _namaAkaunController;

  File? _qrImage;

  @override
  void initState() {
    super.initState();

    // ambil data awal dari global
    _bankController = TextEditingController(text: dataGlobal.companyDataD?.bankName ?? "");
    _noAkaunController = TextEditingController(text: dataGlobal.companyDataD?.accountNumber ?? "");
    _namaAkaunController = TextEditingController(text: dataGlobal.companyDataD?.accountHolderName ?? "");

    // auto fetch company detail dari server jika belum ada
    Future.microtask(() async {
      final provider = context.read<ProviderRikod>();
      await provider.getCompanyDetail(context);

      final company = dataGlobal.companyDataD;
      if (company != null) {
        _bankController.text = company.bankName ?? "";
        _noAkaunController.text = company.accountNumber ?? "";
        _namaAkaunController.text = company.accountHolderName ?? "";
        setState(() {}); // refresh tampilan
      }
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();

    // HANYA minta izin Kamera (Permission.camera)
    // Izin Galeri/Photos TIDAK diperlukan lagi untuk ImagePicker di Android baru.
    var statusCamera = await Permission.camera.request();

    // Variabel untuk menyimpan hasil pilihan
    XFile? pickedFile;

    // Cek jika izin kamera ditolak dan pengguna tidak bisa menggunakan kamera
    if (statusCamera.isDenied) {
      // Tampilkan BottomSheet untuk Galeri saja jika kamera ditolak
      // (Jika Galeri dipakai, Photo Picker tetap berfungsi tanpa izin)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Izin kamera ditolak. Hanya dapat memilih dari Galeri.")),
      );
    }

    // Tampilkan Bottom Sheet dengan opsi yang tersedia
    pickedFile = await showModalBottomSheet<XFile?>(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              // Opsi 1: Kamera (Hanya tampil jika izin Kamera diizinkan)
              if (statusCamera.isGranted)
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title: const Text("Ambil dari Kamera"),
                  onTap: () async {
                    Navigator.pop(
                      context,
                      await picker.pickImage(source: ImageSource.camera),
                    );
                  },
                ),

              // Opsi 2: Galeri (Selalu tampil karena tidak butuh izin runtime)
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Pilih dari Galeri"),
                onTap: () async {
                  // ImageSource.gallery akan memanggil Photo Picker
                  Navigator.pop(
                    context,
                    await picker.pickImage(source: ImageSource.gallery),
                  );
                },
              ),
            ],
          ),
        );
      },
    );

    // Proses file yang dipilih
    if (pickedFile != null) {
      setState(() {
        _qrImage = File(pickedFile!.path); // Pastikan _qrImage adalah File?
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    final companyProvider = context.watch<ProviderRikod>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tetapan Pembayaran"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: companyProvider.isLoadingCompanyDetail
          ? const GlobalLoading()
          : Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Ubah Maklumat pembayaran Anda",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                "Untuk kegunaan resit dan invois",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              // Nama Bank
              TextFormField(
                controller: _bankController,
                decoration: InputDecoration(
                  labelText: "Nama Bank",
                  suffixIcon: const Icon(Icons.edit),
                  border: const UnderlineInputBorder(),
                ),
                validator: (val) => val == null || val.isEmpty ? "Nama Bank wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // No Akaun
              TextFormField(
                controller: _noAkaunController,
                decoration: InputDecoration(
                  labelText: "No. Akaun Bank",
                  suffixIcon: const Icon(Icons.edit),
                  border: const UnderlineInputBorder(),
                ),
                validator: (val) => val == null || val.isEmpty ? "No. Akaun wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Nama Pemilik Akaun
              TextFormField(
                controller: _namaAkaunController,
                decoration: InputDecoration(
                  labelText: "Nama Akaun Bank",
                  suffixIcon: const Icon(Icons.edit),
                  border: const UnderlineInputBorder(),
                ),
                validator: (val) => val == null || val.isEmpty ? "Nama Akaun wajib diisi" : null,
              ),
              const SizedBox(height: 24),

              Align(
                alignment: Alignment.center,
                child: const Text(
                  "QR Duitnow",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),

// 🔹 Tombol "Tukar Gambar" jika sudah ada gambar
              if (_qrImage != null || (dataGlobal.companyDataD?.qrPayment?.isNotEmpty ?? false))
                Center(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryColor, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    ),
                    onPressed: _pickImage,
                    child: Text(
                      'Tukar Gambar',
                      style: TextStyle(color: primaryColor),
                    ),
                  ),
                ),
              const SizedBox(height: 8),

// 🔹 Area gambar (dengan fallback)
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _qrImage != null
                  // ✅ jika user baru pilih gambar
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Center(
                      child: Image.file(_qrImage!, fit: BoxFit.fitHeight),
                    ),
                  )
                      : (dataGlobal.companyDataD?.qrPayment?.isNotEmpty ?? false)
                  // ✅ jika sudah ada gambar dari server
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Center(
                      child: Image.network('${ Api.baseUrl2}upload_image/qrPayment/${dataGlobal.companyDataD!.qrPayment!}'

                        ,
                        fit: BoxFit.fitHeight,
                        errorBuilder: (_, __, ___) => Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.broken_image, size: 60, color: Colors.grey),
                            const SizedBox(height: 8),
                            Text("Gagal memuat gambar", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                  )
                  // ✅ fallback jika belum ada gambar sama sekali
                      : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image, size: 60, color: primaryColor),
                        const SizedBox(height: 8),
                        Text(
                          "Tekan untuk upload",
                          style: TextStyle(color: primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const Spacer(),

              // Tombol Simpan
              SizedBox(
                width: double.infinity,
                child: Consumer<ProviderRikod>(
                  builder: (context, pro, child) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: pro.isLoadingUpdateBank ? Colors.grey : primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: pro.isLoadingUpdateBank
                          ? null
                          : () async {
                        // ✅ Validasi form tetap jalan
                        if (!_formKey.currentState!.validate()) return;

                        // ✅ Tidak perlu wajib upload QR, jadi hapus pengecekan _qrImage

                        await pro.updateBank(
                          context,
                          _namaAkaunController.text,
                          _bankController.text,
                          _noAkaunController.text,
                          _qrImage, // sekarang bisa null
                        );
                      },
                      child: const Text(
                        "Simpan Perubahan",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    );
                  },
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
