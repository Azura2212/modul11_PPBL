import 'kategori.dart';
import 'user.dart';

class Laporan {
  final int id;
  final int userId;
  final int kategoriId;
  final String judul;
  final String lokasi;
  final String deskripsi;
  final int nominal;
  final String status;
  final String? buktiName;
  final String? buktiUrl;
  final String createdAt;
  final User? user;
  final Kategori? kategori;

  const Laporan({
    required this.id,
    required this.userId,
    required this.kategoriId,
    required this.judul,
    required this.lokasi,
    required this.deskripsi,
    required this.nominal,
    required this.status,
    this.buktiName,
    this.buktiUrl,
    required this.createdAt,
    this.user,
    this.kategori,
  });

  factory Laporan.fromJson(Map<String, dynamic> json) {
    return Laporan(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      kategoriId: (json['kategori_id'] as num).toInt(),
      judul: (json['judul'] ?? '').toString(),
      lokasi: (json['lokasi'] ?? '').toString(),
      deskripsi: (json['deskripsi'] ?? '').toString(),
      nominal: (json['nominal'] as num?)?.toInt() ?? 0,
      status: (json['status'] ?? 'Menunggu Verifikasi').toString(),
      buktiName: json['bukti_name']?.toString(),
      buktiUrl: json['bukti_url']?.toString(),
      createdAt: (json['created_at'] ?? '').toString(),
      user: json['user'] is Map<String, dynamic>
          ? User.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      kategori: json['kategori'] is Map<String, dynamic>
          ? Kategori.fromJson(json['kategori'] as Map<String, dynamic>)
          : null,
    );
  }
}
