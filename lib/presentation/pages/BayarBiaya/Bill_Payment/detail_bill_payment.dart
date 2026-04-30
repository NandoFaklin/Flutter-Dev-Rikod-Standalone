import 'package:flutter/material.dart';
import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/nav_utils.dart';
import '../payment/failed.dart';
import '../payment/prosses.dart';
import '../payment/succes.dart';

class DetailBillPayment extends StatefulWidget {
  const DetailBillPayment({super.key});

  @override
  State<DetailBillPayment> createState() => _DetailBillPaymentState();
}

class _DetailBillPaymentState extends State<DetailBillPayment> {
  final TextEditingController _controller = TextEditingController(
    text: "1234567890",
  );

  String? status; // null = default, "found", "not_found"
  final String defaultAccount = "1234567890";

  void _checkAccount() {
    if (_controller.text == defaultAccount) {
      setState(() {
        status = "found";
      });
    } else {
      setState(() {
        status = "not_found";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Detail Bill Payment",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Produk
            Card(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      "assets/images/box.jpg",
                      height: 90,
                      width: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "AKSB",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Description",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Account No",
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text(
              "Mohon ketik nomor akaun anda dan tekan “check” ",
              style: TextStyle(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 20),

            // Input
            const Text(
              "Account No",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Ex: $defaultAccount",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),

            // Tombol Check
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _checkAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Check",style: TextStyle(color: Colors.white),),
              ),
            ),
            const SizedBox(height: 16),

            // Kondisi hasil check
            if (status == "found") ...[
              const Text(
                "Nomor Ditemukan",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    ListTile(
                      title: Text("Account Name :"),
                      trailing: Text("Low Wai Sun"),
                    ),
                    Divider(),
                    ListTile(
                      title: Text("Outstanding Amount :"),
                      trailing: Text("MYR 349.74"),
                    ),
                    Divider(),
                    ListTile(
                      title: Text("Statement Date :"),
                      trailing: Text("2019-06-17"),
                    ),
                    Divider(),
                    ListTile(
                      title: Text("Last Payment Amount :"),
                      trailing: Text("MYR 123.89"),
                    ),
                  ],
                ),
              ),
            ] else if (status == "not_found") ...[
              const Text(
                "Nomor Tidak Ditemukan",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("NO ENTRY"), Text("NO ENTRY")],
                ),
              ),
            ],

            const Spacer(),

            // Tombol Lanjutkan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: status == "found" ? () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (context) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.timelapse, color: Colors.amber),
                            title: const Text("Process"),
                            onTap: () {
                              Navigator.pop(context); // tutup popup
                              Nav.to(ReloadStatusProsses()); // arahkan ke page process
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.check_circle, color: Colors.green),
                            title: const Text("Success"),
                            onTap: () {
                              Navigator.pop(context);
                              Nav.to(ReloadStatusSucces()); // arahkan ke page success
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.error, color: Colors.red),
                            title: const Text("Failed"),
                            onTap: () {
                              Navigator.pop(context);
                              Nav.to(ReloadStatusFailed()); // arahkan ke page failed
                            },
                          ),
                        ],
                      );
                    },
                  );
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: status == "found"
                      ? primaryColor
                      : Colors.grey[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Lanjutkan Pembayaran",style: TextStyle(color: Colors.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
