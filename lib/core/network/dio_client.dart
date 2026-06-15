import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/api_constants.dart';
import '../errors/failures.dart';

class DioClient {
  DioClient._();
  static final DioClient instance = DioClient._();

  late final Dio _sholat;
  late final Dio _quran;
  late final Dio _doa;

  void init() {
    final options = BaseOptions(
      connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
      receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
      headers: {'Content-Type': 'application/json'},
    );

    _sholat = Dio(options.copyWith(baseUrl: ApiConstants.sholatBaseUrl))
      .._addInterceptors();
    _quran = Dio(options.copyWith(baseUrl: ApiConstants.quranBaseUrl))
      .._addInterceptors();
    _doa = Dio(options.copyWith(baseUrl: ApiConstants.doaBaseUrl))
      .._addInterceptors();
  }

  Dio get sholat => _sholat;
  Dio get quran => _quran;
  Dio get doa => _doa;
}

extension _DioExtension on Dio {
  void _addInterceptors() {
    interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => debugPrint('🌐 DIO: $obj'),
      ),
    );
  }
}

/// Convert DioException to Failure
Failure handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure('Koneksi timeout. Periksa jaringan Anda.');
    case DioExceptionType.badResponse:
      final code = e.response?.statusCode ?? 0;
      return ServerFailure('Server error ($code). Coba lagi nanti.');
    case DioExceptionType.connectionError:
      return const NetworkFailure('Tidak ada koneksi internet.');
    default:
      return UnknownFailure(e.message ?? 'Terjadi kesalahan tidak diketahui.');
  }
}
