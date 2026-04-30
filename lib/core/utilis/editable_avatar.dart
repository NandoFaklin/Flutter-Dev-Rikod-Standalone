// File: editable_circle_avatar.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditableCircleAvatar extends StatefulWidget {
  final double radius;
  final String? initialImageUrl;
  // Callback untuk mengirim file gambar yang dipilih ke parent widget
  final void Function(File imageFile) onImageSelected;

  const EditableCircleAvatar({
    super.key,
    this.radius = 50,
    this.initialImageUrl,
    required this.onImageSelected,
  });

  @override
  State<EditableCircleAvatar> createState() => _EditableCircleAvatarState();
}

class _EditableCircleAvatarState extends State<EditableCircleAvatar> {
  File? _imageFile;

  // Fungsi untuk menampilkan pilihan sumber gambar (kamera/galeri)
  Future<void> _showImageSourceActionSheet(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Pilih dari Galeri'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Ambil dengan Kamera'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Fungsi inti untuk mengambil gambar menggunakan image_picker
  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(source: source, imageQuality: 80, maxWidth: 800);
      if (pickedFile != null) {
        final imageFile = File(pickedFile.path);
        setState(() {
          _imageFile = imageFile;
        });
        // Panggil callback untuk memberitahu parent widget
        widget.onImageSelected(imageFile);
      }
    } catch (e) {
      // Tangani error jika terjadi (misalnya, izin ditolak)
      print("Gagal mengambil gambar: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // Menentukan gambar mana yang akan ditampilkan:
    // 1. Gambar yang baru dipilih (_imageFile)
    // 2. Gambar awal dari URL (widget.initialImageUrl)
    // 3. Placeholder jika tidak ada keduanya
    ImageProvider<Object> backgroundImage;
    if (_imageFile != null) {
      backgroundImage = FileImage(_imageFile!);
    } else if (widget.initialImageUrl != null && widget.initialImageUrl!.isNotEmpty) {
      backgroundImage = NetworkImage(widget.initialImageUrl!);
    } else {
      // Fallback jika tidak ada gambar, bisa diganti dengan asset gambar default
      backgroundImage = const AssetImage('assets/placeholder_avatar.png'); // Pastikan Anda punya asset ini
    }

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Lingkaran Avatar Utama
        CircleAvatar(
          radius: widget.radius,
          backgroundImage: backgroundImage,
          // Menambahkan child jika gambar gagal dimuat (misalnya dari network)
          onBackgroundImageError: (_, __) {
            // Handle error, mungkin dengan menampilkan icon default
          },
          child: _imageFile == null && (widget.initialImageUrl == null || widget.initialImageUrl!.isEmpty)
              ? Icon(Icons.person, size: widget.radius, color: Colors.grey.shade400)
              : null,
          backgroundColor: Colors.grey.shade200,
        ),

        // Tombol Ikon Kamera
        GestureDetector(
          onTap: () => _showImageSourceActionSheet(context),
          child: Container(
            height: widget.radius * 0.55, // Ukuran proporsional
            width: widget.radius * 0.55,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(1, 2),
                )
              ],
            ),
            child: Icon(
              Icons.camera_alt,
              color: Colors.grey.shade700,
              size: widget.radius * 0.3, // Ukuran ikon proporsional
            ),
          ),
        ),
      ],
    );
  }
}