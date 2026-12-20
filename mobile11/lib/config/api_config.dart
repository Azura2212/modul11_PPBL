// ============================================================
// KONFIGURASI ALAMAT API
// ============================================================
// Jalankan Laravel dengan perintah:
//   php artisan serve --host=0.0.0.0 --port=8000
//
// Untuk Flutter Windows, gunakan localhost. Untuk HP fisik, ganti dengan
// IP LAN laptop; untuk Android Emulator, gunakan '10.0.2.2'.

class ApiConfig {
  static const String ip = '127.0.0.1';
  static const String port = '8000';

  // Hasil akhirnya: http://127.0.0.1:8000/api
  static const String baseUrl = 'http://$ip:$port/api';
}
