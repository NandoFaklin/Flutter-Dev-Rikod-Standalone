// lib/screens/detail_kursus_screen.dart
import 'package:rikod_dev/presentation/pages/khursus/khursus_pembayaran.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_color.dart';
import '../../../core/utilis/nav_utils.dart';
import '../../../core/utilis/pink_button.dart';
import '../../../data/provider/provider_course.dart';
import '../../../data/provider/provider_payment.dart';

class KhursusDetail extends StatefulWidget {
  final int courseId; // tambahkan parameter courseId
  const KhursusDetail({super.key, required this.courseId});

  @override
  State<KhursusDetail> createState() => _KhursusDetailState();
}

class _KhursusDetailState extends State<KhursusDetail> {
  late ProviderCourse provider;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<ProviderCourse>(context, listen: false);
    // Ambil detail course
    Future.microtask(() => provider.getCourseDetail(context, widget.courseId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
              onTap: Nav.back,
              child: Image.asset('assets/images/back.png',fit: BoxFit.cover,height: 90,)),
        ),
        title:  Text('Maklumat Kursus',style: TextStyle(color: primaryColor,),),
      ),
      body: Consumer<ProviderCourse>(
        builder: (context, provider, child) {
          if (provider.isLoadingDetail) {
            return const Center(child: CircularProgressIndicator());
          }

          final detail = provider.courseDetailResponse?.data;

          if (detail == null) {
            return const Center(child: Text('Gagal memuat data kursus.'));
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                detail.cover != null
                    ? Image.network(
                  detail.cover!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )
                    : Image.asset(
                  'assets/images/khursus.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitleAndPrice(detail),
                      const SizedBox(height: 16),
                      _buildInfoRow(
                        detail.date ?? '-',
                        '${detail.startTime ?? '-'} - ${detail.endTime ?? '-'}',
                        detail.description ?? '-',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<ProviderCourse>(
        builder: (context, provider, child) {
          final detail = provider.courseDetailResponse?.data;
          if (detail == null) return const SizedBox();

          return _buildBottomButton(detail);
        },
      ),
    );
  }

  Widget _buildTitleAndPrice(data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            data.course ?? '-',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          (data.price == "0.00" || data.price == "0") ? 'GRATIS' : 'RM${data.price}',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String text1 ,String text2, String textdes) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF9F8F8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text1, style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w600)),
              Text(text2, style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 24),
          Html(
            data: textdes ?? "",
            style: {
              "body": Style(
                fontSize: FontSize(14.0),
                fontWeight: FontWeight.w400,
                color: Colors.black54,
                lineHeight: LineHeight(1.5),
              ),
            },
          )

        ],
      ),
    );
  }

  Widget _buildBottomButton(data) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text('Kuota',style: TextStyle(fontWeight: FontWeight.w600)),
              Text('${data.currentQuota ?? '-'} Orang',style: const TextStyle(fontWeight: FontWeight.w400)),
            ],
          ),
          const SizedBox(width: 15),
          // Bungkus dengan InkWell agar bisa diklik dan ada efek splash
          Consumer<ProviderCourse>(
            builder: (context, value, child) {
              return Expanded(
                child: CustomButton(
                  text: value.isLoadingPayment ? "loading" : "Daftar Kursus",
                  onPressed: value.isLoadingPayment ? () {} : () async {
                    final courseId = data.id.toString();
                    // Panggil API payment
                    await value.postPayment(context, idCourse: courseId);
                  },
                ),
              );
            },
          )

        ],
      ),
    );
  }
}
