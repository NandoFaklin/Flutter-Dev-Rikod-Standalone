import 'dart:async';
import 'package:flutter/material.dart';
import '../utilis/notification_utils.dart';
import 'either.dart';
import 'failure.dart';


Future<Either<Failure, T>> safeApiCall<T>({
  required Future<Either<Failure, T>> Function() call,
  required BuildContext context,
  Duration timeout = const Duration(seconds: 25),
}) async {
  try {
    final result = await call().timeout(timeout);
    return result;
  } on TimeoutException {
    NotificationUtils.showDialogError(
      context,
          () {
        Navigator.of(context).pop();
      },
      widget: const Text(
        'Permintaan melebihi batas waktu. Silakan coba lagi.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
      textButton: 'Tutup',
    );
    return Either.error(Failure('Request timeout'));
  } catch (e) {
    return Either.error(Failure('Permintaan melebihi batas waktu. Silakan coba lagi.'));
  }
}
