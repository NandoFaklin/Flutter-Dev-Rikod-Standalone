// lib/screens/kursus_screen.dart
import 'package:rikod_dev/core/constants/app_color.dart';
import 'package:rikod_dev/core/utilis/nav_utils.dart';
import 'package:rikod_dev/data/data_source/data_global.dart';
import 'package:rikod_dev/data/provider/provider_course.dart';
import 'package:rikod_dev/presentation/pages/khursus/khursus_detail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/model/course/res_list_course.dart';


class KhursusDashboard extends StatefulWidget {
  const KhursusDashboard({super.key});

  @override
  State<KhursusDashboard> createState() => _KhursusDashboardState();
}

class _KhursusDashboardState extends State<KhursusDashboard> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ProviderCourse>(context, listen: false).getCourseList(context);
    });
  }

  bool _isFizikalSelected = true;
  TextEditingController _searchController = TextEditingController();
  DateTime? _selectedDate;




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
        title:  Text('Kursus',style: TextStyle(color: primaryColor,),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildProfileCard(context),
              const SizedBox(height: 20),
              _buildAchievementCard(),
              const SizedBox(height: 20),
              _buildSearchAndFilterRow(),
              const SizedBox(height: 20),
              _buildCourseTypeToggle(),
              const SizedBox(height: 20),
              // Daftar Kursus
              // Daftar Kursus pakai Provider dan filter
              Consumer<ProviderCourse>(
                builder: (context, provider, child) {
                  if (provider.isLoadingList) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (provider.courseListResponse == null || provider.courseListResponse!.data!.isEmpty) {
                    return const Center(child: Text('Tidak ada kursus.'));
                  }

                  // Filter berdasarkan toggle
                  final filteredCourses = provider.courseListResponse!.data!.where((course) {
                    final matchesCategory = _isFizikalSelected
                        ? course.category == 'offline'
                        : course.category == 'online';
                    final matchesSearch = course.title
                        ?.toLowerCase()
                        .contains(_searchController.text.toLowerCase()) ??
                        false;

                    bool matchesDate = true;
                    if (_selectedDate != null && course.date != null) {
                      try {
                        final courseDate = DateTime.parse(course.date!);
                        matchesDate = courseDate.year == _selectedDate!.year &&
                            courseDate.month == _selectedDate!.month &&
                            courseDate.day == _selectedDate!.day;
                      } catch (_) {
                        matchesDate = true; // fallback jika format tanggal tidak valid
                      }
                    }

                    return matchesCategory && matchesSearch && matchesDate;
                  }).toList();




                  return Column(
                    children: filteredCourses
                        .map((course) => _buildCourseListItem(context, course))
                        .toList(),
                  );
                },
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchAndFilterRow() {
    return Row(
      children: [
        // 🔍 Search Box
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black.withOpacity(0.4), width: 1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari kursus...',
                prefixIcon: const Icon(Icons.search, color: Colors.black54),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // 📅 Filter Icon
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black.withOpacity(0.4), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_alt_outlined, color: Colors.black87),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _selectedDate ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );

              if (picked != null) {
                setState(() {
                  _selectedDate = picked;
                });
              }
            },
          ),
        ),


      ],
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xfff1749d),
            const Color(0xffb51874)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(30)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage:
                dataGlobal.profileData?.photoProfile != null
                    ? NetworkImage(
                  dataGlobal.profileData?.photoProfile ?? '',
                )
                    : const AssetImage("assets/images/man_236832.png")
                as ImageProvider,
              ),
              const SizedBox(width: 15),
               Text(
                dataGlobal.profileData?.fullname.toString() ?? "",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _profileStat('Kursus Selesai :', dataGlobal.profileData?.totalJoinCourse.toString() ?? '0'),
              _profileStat('Level :', dataGlobal.profileData?.lavel.toString() ?? '0'),
            ],
          )
        ],
      ),
    );
  }

  Widget _profileStat(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10,horizontal: 16),
      decoration: BoxDecoration(
        color: Color(0xFFF1739C),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
          const SizedBox(width: 10),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildAchievementCard() {
    return Card(
      color: Color(0XFFD7EFFB),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pencapaian Saya', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: double.tryParse(dataGlobal.profileData?.percentageCourse.toString() ?? '0'),
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(width: 10),
                Text('${dataGlobal.profileData?.percentageCourse.toString() ?? '0'}%', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCourseTypeToggle() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => setState(() => _isFizikalSelected = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _isFizikalSelected ? primaryColor : Colors.white,
              foregroundColor: _isFizikalSelected ? Colors.white : primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),side: BorderSide(color: primaryColor)),
            ),
            child: const Text('Kursus Fizikal', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: () => setState(() => _isFizikalSelected = false),
            style: ElevatedButton.styleFrom(
              backgroundColor: !_isFizikalSelected ? primaryColor : Colors.white,
              foregroundColor: !_isFizikalSelected ? Colors.white : primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),side: BorderSide(color: primaryColor)),
            ),
            child: const Text('Kursus Online', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildCourseListItem(BuildContext context, Course course) {
    return Card(
      color: const Color(0xffE8E7E7),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: const Icon(Icons.home_filled, color: Colors.grey),
        title: Text(course.title ?? '-', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(course.date ?? '-'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => KhursusDetail(courseId: course.id ?? 0),
            ),
          );
        },
      ),
    );
  }

}