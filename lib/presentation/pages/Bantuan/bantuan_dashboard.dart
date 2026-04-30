import 'package:flutter/material.dart';

class BantuanDashboard extends StatefulWidget {
  const BantuanDashboard({super.key});

  @override
  State<BantuanDashboard> createState() => _BantuanDashboardState();
}

class _BantuanDashboardState extends State<BantuanDashboard> {
  final primaryColor = Colors.pink;

  // Data pertanyaan & jawaban
  final List<Map<String, String>> faqList = [
    {
      "question": "Bagaimana Membuat Invois?",
      "answer":
      "Untuk membuat invois, masuk ke menu invois, isi detail pelanggan, produk, dan simpan."
    },
    {
      "question": "Bagaimana saya mencetak resit?",
      "answer":
      "Untuk mencetak resit, pilih transaksi, lalu tekan tombol cetak di bagian bawah."
    },
    {
      "question": "Bagaimana saya melihat laporan perniagaan saya",
      "answer":
      "Untuk mencetak resit, pilih transaksi, lalu tekan tombol cetak di bagian bawah."
    },
    {
      "question": "Kenapa produk saya tidak dipaparkan di Mybzar?",
      "answer":
      "Untuk mencetak resit, pilih transaksi, lalu tekan tombol cetak di bagian bawah."
    },
  ];

  int expandedIndex = -1; // untuk melacak tile yang sedang expand

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BANTUAN"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(right: 16,left: 16,bottom: 0,top: 16),
              itemCount: faqList.length,
              itemBuilder: (context, index) {
                final item = faqList[index];
                final isExpanded = expandedIndex == index;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isExpanded ? primaryColor.withOpacity(0.3) : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isExpanded ? primaryColor.withOpacity(0.5) : Colors.white),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      initiallyExpanded: isExpanded,
                      tilePadding: const EdgeInsets.symmetric(horizontal: 12),
                      childrenPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      title: Text(
                        item["question"]!,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: primaryColor ,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            item["answer"]!,
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ),
                      ],
                      onExpansionChanged: (expanded) {
                        setState(() {
                          expandedIndex = expanded ? index : -1;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
            Text(
              "Video Tutorial",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 10),
        
            // List Tutorial
            _buildTutorialItem(
              image: "assets/images/invois_ft.jpg",
              text: "Membuat Invois melalui Rikot",
            ),
            _buildTutorialItem(
              image: "assets/images/resit_ft.png",
              text: "Membuat Resit Secara langsung untuk bayaran tunai",
            ),
            _buildTutorialItem(
              image: "assets/images/serti_ft.jpg",
              text: "Membuat turun Sijil keahlian",
            ),
        

        
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  ">> Lihat Seterusnya",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildTutorialItem({required String image, required String text}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16,left: 16,right: 16),
    child: Row(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.pinkAccent),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Image.asset(
              image,
              width: 100,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    ),
  );
}
