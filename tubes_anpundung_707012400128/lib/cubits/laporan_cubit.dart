import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/upload_file.dart';
import '../services/api_service.dart';
import 'laporan_state.dart';

class LaporanCubit extends Cubit<LaporanState> {
  final ApiService _api;
  int? _activeKategoriId;

  LaporanCubit(this._api) : super(const LaporanInitial());

  int? get activeKategoriId => _activeKategoriId;

  Future<void> loadLaporans({int? kategoriId}) async {
    _activeKategoriId = kategoriId;
    emit(const LaporanLoading());
    try {
      final items = await _api.getLaporans(kategoriId: kategoriId);
      emit(LaporanLoaded(items));
    } catch (e) {
      emit(LaporanError(e.toString()));
    }
  }

  Future<String?> createLaporan({
    required String token,
    required int kategoriId,
    required String judul,
    required String lokasi,
    required String deskripsi,
    required int nominal,
    UploadFile? bukti,
  }) async {
    emit(const LaporanLoading());
    try {
      await _api.createLaporan(
        token: token,
        kategoriId: kategoriId,
        judul: judul,
        lokasi: lokasi,
        deskripsi: deskripsi,
        nominal: nominal,
        bukti: bukti,
      );
      final items = await _api.getLaporans(kategoriId: _activeKategoriId);
      emit(LaporanLoaded(items));
      return null;
    } catch (e) {
      final msg = e.toString();
      emit(LaporanError(msg));
      return msg;
    }
  }

  Future<String?> updateLaporan({
    required String token,
    required int id,
    required int kategoriId,
    required String judul,
    required String lokasi,
    required String deskripsi,
    required int nominal,
    required String status,
    UploadFile? bukti,
    bool hapusBukti = false,
  }) async {
    emit(const LaporanLoading());
    try {
      await _api.updateLaporan(
        token: token,
        id: id,
        kategoriId: kategoriId,
        judul: judul,
        lokasi: lokasi,
        deskripsi: deskripsi,
        nominal: nominal,
        status: status,
        bukti: bukti,
        hapusBukti: hapusBukti,
      );
      final items = await _api.getLaporans(kategoriId: _activeKategoriId);
      emit(LaporanLoaded(items));
      return null;
    } catch (e) {
      final msg = e.toString();
      emit(LaporanError(msg));
      return msg;
    }
  }

  Future<String?> deleteLaporan({
    required String token,
    required int id,
  }) async {
    emit(const LaporanLoading());
    try {
      await _api.deleteLaporan(token: token, id: id);
      final items = await _api.getLaporans(kategoriId: _activeKategoriId);
      emit(LaporanLoaded(items));
      return null;
    } catch (e) {
      final msg = e.toString();
      emit(LaporanError(msg));
      return msg;
    }
  }
}
