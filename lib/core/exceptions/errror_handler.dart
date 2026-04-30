import 'package:rikod_dev/core/exceptions/failure.dart';
import 'package:dio/dio.dart';

Failure handleApiError(DioException e) {
  final data = e.response?.data;

  // Jika API mengembalikan JSON
  if (data is Map<String, dynamic>) {
    final apiMessage = data['message'] ?? "Terjadi kesalahan";

    String combinedMessage = apiMessage;

    // Jika ada data validation errors, gabungkan
    final errors = data['data'];
    if (errors != null && errors is Map<String, dynamic>) {
      errors.forEach((key, value) {
        if (value is List) combinedMessage += "\n${value.join(", ")}";
      });
    }

    return Failure(combinedMessage, e.response?.statusCode);
  }

  // fallback untuk network error / non-JSON
  return Failure(e.message ?? "Tidak dapat terhubung ke server", e.response?.statusCode);
}
