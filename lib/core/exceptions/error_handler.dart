
import 'package:rikod_dev/presentation/pages/Auth/welcome_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../utilis/nav_utils.dart';
import '../utilis/notification_utils.dart';
import 'failure.dart';


class ErrorHandler implements Exception {
  late Failure failure;

  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      // Handle Dio error, can be API response error or Dio itself error
      failure = _handleDioError(error);
    } else {
      // Handle other types of error
      failure = Failure('unknown error');
    }
  }

  Failure _handleDioError(DioException error) {
    if (error.response?.statusCode == 401) {
      // // Prefs().clearSession();
      // showSessionExpiredDialog();
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return Failure('connection lost');

      case DioExceptionType.sendTimeout:
        return Failure('request timeout');

      case DioExceptionType.receiveTimeout:
        return Failure('response timeout');

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.cancel:
        return Failure('request cancelled');

      case DioExceptionType.unknown:
        return Failure('unknown error occurred');

      case DioExceptionType.badCertificate:
        return Failure('ssl_certificate error');

      case DioExceptionType.connectionError:
        return Failure('connection error');

      default:
        return Failure('unexpected error');
    }
  }

  Failure _handleBadResponse(DioException error) {
    switch (error.response!.statusCode) {
      case 400:
        return Failure('invalid request');

      case 401:
      // Prefs().clearSession();
      //   showSessionExpiredDialog();
        return Failure('unauthorized');

      case 403:
        return Failure(
            error.response?.data["message"] ?? 'access denied');

      case 404:
        return Failure('not found');

      case 429:
        return Failure('too many requests');

      case 500:
        return Failure('internal server error');

      default:
        return Failure('unknown error occurred');
    }
  }
}

void showSessionExpiredDialog() {
  final context = navigatorKey.currentContext;

  if (context == null) {
    debugPrint("Context is null, cannot show session dialog.");
    return;
  }

  WidgetsBinding.instance.addPostFrameCallback((_) {
    debugPrint("Context is not null, can show session dialog.");
    NotificationUtils.showDialogError(
      context,
          () {
        Nav.toAll(const WelcomePage());
      },
      textButton: 'Oke',
      widget: const Text(
        'Sesi anda habis, silakan login kembali.',
        textAlign: TextAlign.center,
      ),
    );
  });
}



