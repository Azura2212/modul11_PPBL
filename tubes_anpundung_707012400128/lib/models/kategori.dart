class Kategori {
  final int id;
  final String namaKategori;
  final String? deskripsi;
  final int laporansCount;

  const Kategori({
    required this.id,
    required this.namaKategori,
    this.deskripsi,
    this.laporansCount = 0,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: (json['id'] as num).toInt(),
      namaKategori: (json['nama_kategori'] ?? '').toString(),
      deskripsi: json['deskripsi']?.toString(),
      laporansCount: (json['laporans_count'] as num?)?.toInt() ?? 0,
    );
  }
}
