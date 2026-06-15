// ============================================================
// API Constants
// ============================================================
class ApiConstants {
  ApiConstants._();

  // Jadwal Sholat
  static const String sholatBaseUrl = 'https://api.myquran.com/v2';

  // Al-Quran
  static const String quranBaseUrl = 'https://equran.id/api/v2';

  // Doa
  static const String doaBaseUrl = 'https://doa-doa-api-ahmadramadhan.fly.dev';

  // Timeouts
  static const int connectTimeout = 15000; // ms
  static const int receiveTimeout = 15000; // ms
}

// ============================================================
// App Constants
// ============================================================
class AppConstants {
  AppConstants._();

  static const String appName = 'Muslim App';
  static const String defaultKotaId = '1206';
  static const String defaultKotaName = 'Depok';
  static const String prefKotaId = 'pref_kota_id';
  static const String prefKotaName = 'pref_kota_name';
}
