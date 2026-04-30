import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rikod_dev/core/constants/app_asset.dart';
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/constants/gap.dart';
import 'package:rikod_dev/core/utilis/pink_button.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/presentation/pages/MyBazzar/chat_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/provider/provider_mybazzar.dart';
import 'package:firebase_database/firebase_database.dart';


class ProdukDetailPage extends StatefulWidget {
  final int productId;
  final String IdOwner;
  const ProdukDetailPage({super.key, required this.productId, required this.IdOwner});

  @override
  State<ProdukDetailPage> createState() => _ProdukDetailPageState();
}

class _ProdukDetailPageState extends State<ProdukDetailPage> {
  String? selectedImageUrl; // nullable agar mudah deteksi default

  @override
  void initState() {
    super.initState();
    checkExistingChat();
    Future.microtask(() {
      final provider = context.read<ProviderMyBazzar>();
      provider.getProductDetail(context, widget.productId);
    });
  }

  final TextEditingController messageController = TextEditingController();

  bool hasExistingChat = false; // jika true -> TextField disembunyikan


  Future<void> checkExistingChat() async {
    final currentUserId = dataGlobal.user?.idUser.toString() ?? "";
    final receiverId = widget.IdOwner;
    final productId = widget.productId;

    if (currentUserId.isEmpty || receiverId.isEmpty) return;

    final sorted = [currentUserId, receiverId]..sort();
    final roomId = "room_${sorted.join('_')}_prod_$productId";

    final roomDoc =
    await FirebaseFirestore.instance.collection("chats").doc(roomId).get();

    if (roomDoc.exists) {
      setState(() {
        hasExistingChat = true;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProviderMyBazzar>();
    final product = provider.productDetail?.data;
    final currentUserId = dataGlobal.profileData?.idMybazzar.toString() ?? "";
    final receiverId = product?.idOwner.toString() ?? "";
    final productId = product?.id.toString();
    final sorted = [currentUserId, receiverId]..sort();
    final roomId = "room_${sorted.join('_')}_prod_$productId";
    final roomRef =
    FirebaseFirestore.instance.collection("chats").doc(roomId);


    if (provider.isLoadingProductDetail) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (product == null) {
      return Scaffold(
        body: const Center(child: Text("Produk tidak ditemukan")),
      );
    }

    // Set gambar default dari API jika belum dipilih user
    final primaryUrl = product.primaryImage.imageUrl;

    final mainImage = selectedImageUrl ?? primaryUrl;

    // Buat list thumbnail:
    // primary image + child_images[]
    final thumbnails = [
      product.primaryImage.imageUrl,
      ...product.childImages.map((e) => e.imageUrl),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Maklumat Produk"),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===============================
            /// GAMBAR UTAMA
            /// ===============================
            if(product.primaryImage.imageUrl == null  || product.primaryImage.imageUrl.isEmpty) ...[
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    AppAsset.imgPpkbiz,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ] else ...[Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      mainImage,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                /// THUMBNAILS DI BAWAH GAMBAR

                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: thumbnails.map((imgUrl) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedImageUrl = imgUrl;
                            });
                          },
                          child: _buildThumbnail(
                            imgUrl,
                            isSelected: imgUrl == mainImage,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),],



            const SizedBox(height: 20),

            /// Nama Produk + Harga
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Text(product.name,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w600),maxLines: 2,),
                    ),
                    SizedBox(height: 5,),
                    Text(product.category.name,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w400)),
                  ],
                ),
                Text(
                  "RM${product.price}",
                  style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Deskripsi
            Text(
              product.description,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 24),

            /// PENJUAL
            Align(
              alignment: Alignment.center,
              child: Text(
                "Maklumat Penjual",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: primaryColor),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.owner.fullname,
                        style:
                        const TextStyle(fontSize: 14, color: Colors.grey)),
                    // Text(product.owner.phoneNumber,
                    //     style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),
            if (!hasExistingChat) ...[
              TextField(
                controller: messageController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Selamat Sejahtera, Adakah barangan ini masih ada?',
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: primaryColor, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: primaryColor, width: 2.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
            const SizedBox(height: 20),

            CustomButton(
              text: 'Mesej',
              onPressed: () async {
                if (currentUserId.isEmpty || receiverId.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Error: ID pengguna tidak valid.')),
                  );
                  return;
                }

                // cek room
                final roomDoc = await roomRef.get();
                if (!roomDoc.exists) {
                  // buat room baru
                  await roomRef.set({
                    "participants": [currentUserId, receiverId],
                    "productId": productId,
                    "productName": product.name,
                    "productPrice": product.price,
                    "productImage": product.primaryImage?.imageUrl ?? "",
                    "lastMessage": "",
                    "lastTimestamp": FieldValue.serverTimestamp(),
                  });

                  // pesan pertama otomatis
                  String initialMessage = messageController.text.trim();
                      if (initialMessage.isEmpty) {
                        initialMessage =
                        "Hai! Saya tertarik dengan produk ini:\n"
                            "📦 ${product.name}\n"
                            "💰 RM${product.price}\n"
                            "${product.primaryImage?.imageUrl != null ? product.primaryImage!.imageUrl : ''}";
                      }

                  await roomRef.collection("messages").add({
                    "senderId": currentUserId,
                    "text": initialMessage,
                    "imageUrl": product.primaryImage?.imageUrl ?? "",
                    "type": "product",
                    "timestamp": FieldValue.serverTimestamp(),
                    "isRead": false,
                    "readAt": null,
                  });

                  await roomRef.update({
                    "lastMessage": initialMessage,
                    "lastTimestamp": FieldValue.serverTimestamp(),
                  });
                }

                // navigasi ke ChatPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatPage(
                      roomId: roomId,
                      currentUserId: currentUserId,
                    ),
                  ),
                );
              },
            ),
            // /// TextField pesan
            // TextField(
            //   controller: messageController,
            //   maxLines: 3,
            //   decoration: InputDecoration(
            //     hintText: 'Selamat Sejahtera, Adakah barangan ini masih ada?',
            //     enabledBorder: OutlineInputBorder(
            //       borderSide: BorderSide(color: primaryColor, width: 2),
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //     focusedBorder: OutlineInputBorder(
            //       borderSide: BorderSide(color: primaryColor, width: 2.5),
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //   ),
            // ),
            //
            //
            // const SizedBox(height: 20),
            //
            // CustomButton(
            //   text: 'Mesej',
            //   onPressed: () async {
            //     final currentUserId = dataGlobal.user?.id.toString() ?? "";
            //     final receiverId = product.idOwner.toString();
            //     final productId = product.id.toString();
            //
            //     if (currentUserId.isEmpty || receiverId.isEmpty) {
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         const SnackBar(content: Text('Error: ID pengguna tidak valid.')),
            //       );
            //       return;
            //     }
            //
            //     // Generate Room ID
            //     final sorted = [currentUserId, receiverId]..sort();
            //     final roomId = "room_${sorted.join('_')}_prod_$productId";
            //
            //     final firestore = FirebaseFirestore.instance;
            //     final roomRef = firestore.collection("chats").doc(roomId);
            //
            //     // Check jika room sudah ada
            //     final roomDoc = await roomRef.get();
            //     if (!roomDoc.exists) {
            //       await roomRef.set({
            //         "participants": [currentUserId, receiverId],
            //         "productId": productId,
            //         "productName": product.name,
            //         "productPrice": product.price,
            //         "productImage": product.primaryImage?.imageUrl ?? "",
            //         "lastMessage": "",
            //         "lastTimestamp": FieldValue.serverTimestamp(),
            //       });
            //     }
            //
            //     // Jika TextField kosong, kirim pesan pertama otomatis
            //     String initialMessage = messageController.text.trim();
            //     if (initialMessage.isEmpty) {
            //       initialMessage =
            //       "Hai! Saya tertarik dengan produk ini:\n"
            //           "📦 ${product.name}\n"
            //           "💰 RM${product.price}\n"
            //           "${product.primaryImage?.imageUrl != null ? product.primaryImage!.imageUrl : ''}";
            //     }
            //
            //     // Kirim pesan pertama
            //     await roomRef.collection("messages").add({
            //       "senderId": currentUserId,
            //       "text": "Hai! Saya tertarik dengan produk ini:\n📦 ${product.name}\n💰 RM${product.price}",
            //       "imageUrl": product.primaryImage?.imageUrl ?? "", // field baru untuk gambar
            //       "type": "product", // optional, menandai ini pesan produk
            //       "timestamp": FieldValue.serverTimestamp(),
            //       "isRead": false,
            //       "readAt": null,
            //     });
            //
            //
            //     await roomRef.update({
            //       "lastMessage": initialMessage,
            //       "lastTimestamp": FieldValue.serverTimestamp(),
            //     });
            //
            //     // Navigasi ke ChatPage
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (_) => ChatPage(
            //           roomId: roomId,
            //           currentUserId: currentUserId,
            //         ),
            //       ),
            //     );
            //   },
            // ),



          ],
        ),
      ),
    );
  }



  /// Thumbnail Builder
  Widget _buildThumbnail(String imageUrl, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Colors.pink : Colors.transparent,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrl,
          height: 65,
          width: 65,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}



// import 'package:datappk_dev/core/constants/app_color.dart';
// import 'package:datappk_dev/core/constants/gap.dart';
// import 'package:datappk_dev/core/utilis/pink_button.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class ProdukDetailPage extends StatelessWidget {
//   const ProdukDetailPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Maklumat Produk"),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.share, color: Colors.black),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Gambar utama
//             Stack(
//               children: [
//                 Center(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Image.asset(
//                       "assets/images/product1.png",
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 10,
//                   left: 0,
//                   right: 0,
//                   child: Container(
//                     padding: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: Colors.black45,
//                       borderRadius: BorderRadiusDirectional.only(
//                         bottomEnd: Radius.circular(10),
//                         bottomStart: Radius.circular(10),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         _buildThumbnail("assets/images/product2.png"),
//                         _buildThumbnail("assets/images/product3.png"),
//                         _buildThumbnail("assets/images/product4.png"),
//                         _buildThumbnail("assets/images/product5.png"),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//
//             // Nama & harga
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: const [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Sambal Tahai",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
//                     ),
//                     Text(
//                       "Putatan, Sabah",
//                       style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
//                     ),
//                   ],
//                 ),
//                 Text(
//                   "RM12.60",
//                   style: TextStyle(
//                     fontSize: 35,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.pink,
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 20),
//
//             // Deskripsi
//             const Text(
//               "Sambal Tahai ialah sambal istimewa dari Sarawak dan Sabah yang diperbuat daripada ikan tahai, sejenis ikan kecil seperti ikan tamban, yang telah disalai atau diasap. Sambal ini mempunyai rasa unik yang berasap, pedas, dan sedikit manis, sesuai dimakan dengan nasi, roti, atau makanan tradisional seperti kelupis dan lemang. Ianya boleh didapati dalam pelbagai varian perisa, termasuk asli, pedas, dan pedas rangup.",
//               style: TextStyle(fontSize: 14, height: 1.5),
//             ),
//             const SizedBox(height: 24),
//
//             // Hubungi
//             Align(
//               alignment: Alignment.center,
//               child:  Text(
//                 "Maklumat Penjual",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,color: primaryColor),
//               ),
//             ),
//             const SizedBox(height: 15),
//
//
//             // Tombol aksi
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Perniagaan Mariah",
//                       style: TextStyle(fontSize: 14,color: Colors.grey),
//                     ),
//                     const Text(
//                       "Putatan , Sabah",
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   ],
//                 ),
//                Spacer(),
//
//               ],
//             ),
//             SizedBox(height: 20,),
//             TextField(
//               maxLines: 3,
//               decoration: InputDecoration(
//                 hintText: 'Selamat Sejahtera, Adakah barangan ini masih ada?',
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: primaryColor, width: 2),
//                   borderRadius: BorderRadius.circular(12), // opsional, untuk sudut melengkung
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: primaryColor, width: 2.5),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20,),
//             CustomButton(text: 'Mesej', onPressed: () {
//
//             },)
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildThumbnail(String asset) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
//       child: Image.asset(asset, height: 70, width: 70, fit: BoxFit.cover),
//     );
//   }
//
// }
