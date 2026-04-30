import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/presentation/pages/Settings/EditProfile/maklumat_pendidikan.dart';
import 'package:rikod_dev/presentation/pages/Settings/EditProfile/maklumat_perniagaan.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_color.dart';
import '../../../../core/utilis/pink_button.dart';
import '../../../../data/provider/provider_auth.dart';
import 'maklumat_pribadi.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderAuth>(
      builder: (context, auth, _) {
        final profile = auth.profileResponse?.data;

        if (auth.isLoadingProfile) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (profile == null) {
          return const Scaffold(
            body: Center(child: Text("Data profil tidak tersedia")),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildProfileHeader(profile),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      InfoCard(
                        onTap: () => Nav.to(maklumatpersonal()),
                        title: 'Maklumat Peribadi',
                        data: {
                          'Emel': profile.email ?? "-",
                          'No. Telefon': profile.phoneNumber ?? "-",
                          'Bangsa': profile.nation?.name ?? "-",
                          'Jantina': profile.gender?.name ?? "-",
                          'Agama': profile.religion?.name ?? "-",
                          'Status Bumiputera': profile.statusNative?.name ?? "-",
                          'Negeri': profile.state?.name ?? "-",
                          'Daerah': profile.city?.name ?? "-",
                          'Poskod': profile.postcode ?? "-",
                          'Alamat': profile.address ?? "-",
                        },
                      ),

                      const SizedBox(height: 16),

                      InfoCard(
                        onTap: () => Nav.to(MaklumatPendidikan()),
                        title: 'Maklumat Pendidikan',
                        data: {
                          'Taraf Pendidikan':
                          profile.statusEducation?.name ?? "-",
                          'Bidang': profile.study?.name ?? "-",
                        },
                      ),

                      const SizedBox(height: 16),

                      InfoCard(
                        onTap: () => Nav.to(MaklumatPeniagaan()),
                        title: 'Maklumat Perniagaan',
                        data: {
                          'PBT': profile.pbt?.name ?? "-",
                          'Nama Perniagaan': profile.nameOfBusiness ?? "-",
                          'Jenis Pendaftaran':
                          profile.categoryPeniagaan?.name ?? "-",
                          'No. Lesen Berniaga': profile.noAhli ?? "-",
                          'Aktiviti Perniagaan':
                          profile.businessActivity?.name ?? "-",
                          'Jenis Kategori':
                          profile.businessType?.name ?? "-",
                          'Emel Perniagaan':
                          profile.emailBusiness ?? "-",
                          'No. Telefon Perniagaan':
                          profile.phoneNumberBusiness ?? "-",
                          'Alamat Perniagaan':
                          profile.businessAddress ?? "-",
                          if (profile.villageGuests?.id != null)
                            'Tamu Desa':
                            profile.villageGuests?.name ?? "-",
                        },
                      ),

                      const SizedBox(height: 24),

                      SizedBox(
                        height: 50,
                        child: CustomButton(
                          onPressed: () => Navigator.pop(context),
                          text: 'Kembali Ke Utama',
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader(dynamic profile) {
    return Container(
      padding: const EdgeInsets.only(top: 30, bottom: 20, left: 20, right: 20),
      decoration: const BoxDecoration(
        color: Color(0xffd21e7c),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: profile.photoProfile != null
                ? NetworkImage(profile.photoProfile)
                : const AssetImage("assets/images/man_236832.png")
            as ImageProvider,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.fullname ?? "-",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                profile.phoneNumber ?? "-",
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



// Widget yang dapat digunakan kembali untuk setiap kartu informasi
// Ini adalah praktik terbaik untuk menghindari pengulangan kode

class InfoCard extends StatelessWidget {
  final String title;
  final Map<String, String> data;
  final VoidCallback onTap;

  const InfoCard({
    Key? key,
    required this.title,
    required this.data,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ambil ukuran layar
    final screenWidth = MediaQuery.of(context).size.width;
    final basePadding = screenWidth * 0.04; // proporsional

    return Container(
      margin: EdgeInsets.symmetric(vertical: screenWidth * 0.025),
      padding: EdgeInsets.all(basePadding),
      decoration: BoxDecoration(
        color: const Color(0xffe3e0e0),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul + ikon edit
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: screenWidth * 0.045, // dinamis
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Icon(Icons.edit, size: screenWidth * 0.05),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.02),

          // Daftar isi
          ...data.entries.map((entry) => _buildInfoRow(context, entry.key, entry.value)).toList(),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(
                fontSize: screenWidth * 0.035,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: screenWidth * 0.033,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
