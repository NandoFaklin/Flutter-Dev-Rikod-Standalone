import 'package:flutter/material.dart';
import 'package:rikod_dev/core/utilis/notification_utils.dart';

import '../model/mesej&notif/getMesej.dart';
import '../repositories/repository_mesej_notifikasi.dart';

class ProviderMesejNotifikasi extends ChangeNotifier {
  final RepoMesejNotifikasi repo = RepoMesejNotifikasi();

  // ---------- STATE ----------
  bool isLoadingMesej = false;

  // ---------- DATA ----------
  GetResMesej? mesejResponse;

  // ---------- GET MESEJ LIST ----------
  Future<void> getMesejList(BuildContext context) async {
    isLoadingMesej = true;
    notifyListeners();

    final response = await repo.getMesejList();

    response.when(
      success: (res) {
        mesejResponse = res;
      },
      error: (e) {
        NotificationUtils.showDialogError(
          context,
              () => Navigator.pop(context),
          widget: Text(
            e.message,
            textAlign: TextAlign.center,
          ),
        );
      },
    );

    isLoadingMesej = false;
    notifyListeners();
  }

  // ---------- OPTIONAL: FILTER / UTIL ----------
  List<MesejData> get mesejList => mesejResponse?.data ?? [];

  // void markAsRead(int id) {
  //   final index = mesejResponse?.data.indexWhere((msg) => msg.id == id);
  //   if (index != null && index >= 0) {
  //     mesejResponse!.data[index] =
  //         mesejResponse!.data[index].copyWith(isRead: "1");
  //     notifyListeners();
  //   }
  // }
}
