import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/data/provider/provider_customer.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:signature/signature.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../../../../data/model/costumer/res_get_consumer.dart';
import '../Costumer/senarai_costumer.dart';
import '../SebutHarga/pdf.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ResitAkhirPage extends StatefulWidget {
  final type;
  const ResitAkhirPage({super.key,required this.type});

  @override
  State<ResitAkhirPage> createState() => _ResitAkhirPageState();
}

class _ResitAkhirPageState extends State<ResitAkhirPage> {
  bool tanpaPelanggan = false;
  bool tanpaBukti = false;
  String? kaedahPembayaran = "CASH";
  File? buktiImage;
  File? tandaTangan;
  String searchQuery = '';

  Future<void> pickBuktiImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);

    if (pickedFile != null) {
      setState(() {
        buktiImage = File(pickedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if(widget.type == 'sebutharga'){
      tanpaBukti = true;
    }
    final provider =
    Provider.of<ProviderCustomer>(context, listen: false);

    // Panggil getCustomers saat halaman pertama kali dibangun
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.getCustomers(context);
    });
  }

  TextEditingController customerController = TextEditingController();
  TextEditingController idcustomerController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    customerController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    String itemName = "";
    switch (widget.type) {
      case 'resit':
        itemName = "Resit";
        break;
      case 'sebutharga':
        itemName = "Sebut Harga";
        break;
      default:
        itemName = "title";
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          "Transaksi Akhir ${itemName}",
          style: const TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Search pelanggan
            Row(
              children: [
                Expanded(
                  child: Consumer<ProviderCustomer>(
                    builder: (context, value, child) {
                      return TextField(
                        controller: customerController,
                        readOnly: true,
                        enabled: !tanpaPelanggan, // klik langsung muncul pop-up
                        decoration: InputDecoration(
                          hintText: "Cari Pelanggan",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) {
                              String searchQuery = '';
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(
                                    context,
                                  ).viewInsets.bottom,
                                  left: 16,
                                  right: 16,
                                  top: 16,
                                ),
                                child: StatefulBuilder(
                                  builder: (context, setModalState) {
                                    final filteredCustomers = value.customers
                                        .where(
                                          (customer) => customer.customerName
                                          .toLowerCase()
                                          .contains(searchQuery.toLowerCase()),
                                    )
                                        .toList();
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        TextField(
                                          decoration: const InputDecoration(
                                            hintText: "Ketik nama pelanggan",
                                            prefixIcon: Icon(Icons.search),
                                            border: OutlineInputBorder(),
                                          ),
                                          onChanged: (val) {
                                            setModalState(() {
                                              searchQuery = val;
                                            });
                                          },
                                        ),
                                        const SizedBox(height: 8),
                                        SizedBox(
                                          height: 300,
                                          child: NotificationListener<ScrollNotification>(
                                            onNotification: (scrollInfo) {
                                              if (!value.isLoadingMore &&
                                                  value.hasMore &&
                                                  scrollInfo.metrics.pixels ==
                                                      scrollInfo.metrics.maxScrollExtent) {
                                                value.getCustomers(context, loadMore: true);
                                              }
                                              return false;
                                            },
                                            child: ListView.builder(
                                              itemCount: filteredCustomers.length +
                                                  (value.isLoadingMore ? 1 : 0),
                                              itemBuilder: (context, index) {
                                                if (index == filteredCustomers.length) {
                                                  return const Padding(
                                                    padding: EdgeInsets.all(8),
                                                    child: Center(child: CircularProgressIndicator()),
                                                  );
                                                }

                                                final customer = filteredCustomers[index];
                                                return ListTile(
                                                  title: Text(customer.customerName),
                                                  subtitle: Text(customer.customerTelp),
                                                  onTap: () {
                                                    customerController.text = customer.customerName;
                                                    idcustomerController.text =
                                                        customer.idCustomer.toString();
                                                    Navigator.pop(context);
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                        ),

                                      ],
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () {
                      Nav.to(SenaraiCostumer());
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// Checkbox pelanggan
            CheckboxListTile(
              value: tanpaPelanggan,
              onChanged: (v) => setState(() => tanpaPelanggan = v ?? false),
              title: Text(
                "Tidak perlukan data pelanggan",
                style: TextStyle(color: primaryColor),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),

            const SizedBox(height: 12),

            ...(
                widget.type == 'sebutharga'
                    ? [
                  const Text(
                    "Terma dan Syarat",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: noteController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Masukkan remark",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ]
                    : [
                  if (!tanpaBukti) const SizedBox(height: 16),

                  if (!tanpaBukti && buktiImage != null)
                    const Text('Gambar Yang Di Pilih'),

                  if (!tanpaBukti && buktiImage == null)
                    _buildActionRow(
                      "Gambar bukti",
                      buktiImage == null ? "Pilih Gambar" : "Ubah Gambar",
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.photo_camera),
                                  title: const Text("Kamera"),
                                  onTap: () {
                                    Navigator.pop(context);
                                    pickBuktiImage(ImageSource.camera);
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.photo_library),
                                  title: const Text("Galeri"),
                                  onTap: () {
                                    Navigator.pop(context);
                                    pickBuktiImage(ImageSource.gallery);
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),

                  if (buktiImage != null && !tanpaBukti)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Image.file(
                        buktiImage!,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  if (!tanpaBukti) const SizedBox(height: 12),

                  if (!tanpaBukti && tandaTangan != null)
                    const Text('Gambar Yang Di Pilih'),

                  if (!tanpaBukti && tandaTangan == null)
                    _buildActionRow(
                      "Tandatangan",
                      tandaTangan == null ? "Tandatangan" : "Ubah Tandatangan",
                      onTap: () async {
                        final result = await showModalBottomSheet<File?>(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) {
                            final controller = SignatureController(
                              penStrokeWidth: 3,
                              penColor: Colors.black,
                              exportBackgroundColor: Colors.white,
                            );
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.of(context).viewInsets.bottom,
                              ),
                              child: SizedBox(
                                height: 400,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Signature(
                                        controller: controller,
                                        backgroundColor: Colors.grey[200]!,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        TextButton(
                                          onPressed: () => controller.clear(),
                                          child: const Text("Bersihkan"),
                                        ),
                                        TextButton(
                                          onPressed: () async {
                                            if (controller.isNotEmpty) {
                                              final data = await controller.toPngBytes();
                                              if (data != null) {
                                                final file = File(
                                                  '${Directory.systemTemp.path}/tanda_tangan.png',
                                                );
                                                await file.writeAsBytes(data);
                                                Navigator.pop(context, file);
                                              }
                                            }
                                          },
                                          child: const Text("Simpan"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                        if (result != null) {
                          setState(() {
                            tandaTangan = result;
                          });
                        }
                      },
                    ),

                  if (tandaTangan != null && !tanpaBukti)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Image.file(
                        tandaTangan!,
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  if (!tanpaBukti) const SizedBox(height: 8),

                  CheckboxListTile(
                    value: tanpaBukti,
                    onChanged: (v) => setState(() => tanpaBukti = v ?? false),
                    title: Text(
                      "Tiada keperluan untuk gambar bukti dan tandatangan",
                      style: TextStyle(color: primaryColor),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                ]
            )

            /// Term & syarat



          ],
        ),
      ),

      /// Bottom bar
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Jumlah Keseluruhan :",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10,),
              /// Total & pembayaran
              Consumer<ProviderRikod>(
                builder: (context, value, child) {
                  return Text(
                    "RM${value.totalPriceWithDiscount.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  );
                },
              ),
              // const SizedBox(height: 6),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     const Text("Pilih Kaedah Pembayaran"),
              //     Text(
              //       kaedahPembayaran ?? "",
              //       style: TextStyle(
              //         fontWeight: FontWeight.bold,
              //         color: primaryColor,
              //       ),
              //     ),
              //   ],
              // ),

              const SizedBox(height: 16),

              /// Button jana resit
              Consumer<ProviderRikod>(
                builder: (context, provider, child) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: provider.isPostingTransaction ? Colors.grey : primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: provider.isPostingTransaction ? null :() async {
                        final idUser = dataGlobal.user?.idUser.toString() ?? "";
                        final idCustomer = int.tryParse(idcustomerController.text) ?? 0;
                        final transactionNote = noteController.text.trim().isEmpty
                            ? "-"
                            : noteController.text.trim();

                        // 🔥 cek kondisi wajib
                        if (!tanpaPelanggan ) {
                          if (idCustomer == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Sila pilih pelanggan!"),
                              ),
                            );
                            return;
                          }
                        }
                        if (!tanpaBukti) {
                          if (buktiImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Sila pilih gambar bukti!"),
                              ),
                            );
                            return;
                          }
                          if (tandaTangan == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Sila buat tandatangan!"),
                              ),
                            );
                            return;
                          }
                        }

                        final latitude = 0.0;
                        final longitude = 0.0;

                        final paymentMethod = "CASH";
                        final totalPrice = double.tryParse(provider.totalPriceWithDiscount.toStringAsFixed(2)) ?? 0;
                        final discount = 0.0;
                        final bool isQuotation = widget.type == "sebutharga" ? true : false;
                        final itemProduct = provider.cart.map((item) => item.id).toList();
                        final itemPrice = provider.cart.map((item) => item.price).toList();
                        final itemQty = provider.cart.map((item) => item.count).toList();
                        final tambahName = provider.cart.map((item) => item.name).toList();
                        final tambahQty = provider.cart.map((item) => item.count).toList();
                        final tambahPrice = provider.cart.map((item) => item.price).toList();
                        final tambahTotal = provider.cart.map((item) => item.discount).toList();

                        final imageRequired = !tanpaBukti;
                        final signatureFile = tanpaBukti ? null : tandaTangan;
                        final reportFile = tanpaBukti ? null : buktiImage;

                        await provider.postTransaction(
                          context,
                          idUser: idUser,
                          transactionNote: transactionNote,
                          latitude: latitude,
                          longitude: longitude,
                          isQuotation: isQuotation,
                          idCustomer: idCustomer,
                          paymentMethod: paymentMethod,
                          totalPrice: totalPrice,
                          discount: discount,
                          itemProduct: itemProduct,
                          itemPrice: itemPrice,
                          itemQty: itemQty,
                          tambahName: tambahName,
                          tambahQty: tambahQty,
                          tambahPrice: tambahPrice,
                          tambahTotal: tambahTotal,
                          imageRequired: imageRequired,
                          signature: signatureFile,
                          report: reportFile,
                          type : itemName
                        );
                      },

                      // _showSuccessSheet,
                      child: const Text(
                        "JANA RESIT",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Resit berjaya dihasilkan!",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 6),
              const Text(
                "Pilih tindakan seterusnya",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildMenuItem(
                    icon: Icons.picture_as_pdf,
                    label: "Resit PDF",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 24),
                  _buildMenuItem(
                    icon: Icons.receipt_long,
                    label: widget.type == 'resit' ? "jana invois" : "Jana Sebut Harga",
                    onTap: () {
                      Nav.to(JanaanPdfPage(type: widget.type == 'resit' ? "jana invois" : "Jana Sebut Harga",));
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }



  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: ungumudaColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryColor, size: 40),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void showCustomerSearchPopUp(
    BuildContext context,
    ResGetCustomer? getResponse,
  ) {
    if (getResponse == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Cari Pelanggan...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value.toLowerCase();
                    });
                  },
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 300, // tinggi list hasil search
                  child: ListView(
                    children: getResponse.data
                        .where(
                          (customer) => customer.customerName
                              .toLowerCase()
                              .contains(searchQuery),
                        )
                        .map(
                          (customer) => ListTile(
                            leading: customer.customerImage.isNotEmpty
                                ? Image.network(
                                    customer.customerImage,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                  )
                                : CircleAvatar(
                                    child: Text(customer.customerName[0]),
                                  ),
                            title: Text(customer.customerName),
                            subtitle: Text(customer.customerTelp),
                            onTap: () {
                              // Pilih customer
                              setState(() {
                                searchQuery =
                                    customer.customerName; // update TextField
                              });
                              Navigator.pop(context); // tutup pop-up
                            },
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Reusable row untuk "Pilih Gambar" & "Tandatangan"
  Widget _buildActionRow(
    String label,
    String actionText, {
    VoidCallback? onTap,
  }) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          InkWell(
            onTap: onTap,
            child: Text(
              actionText,
              style: const TextStyle(
                color: Colors.pink,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
