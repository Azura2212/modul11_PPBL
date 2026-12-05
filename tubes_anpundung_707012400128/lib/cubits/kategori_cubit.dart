import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/api_service.dart';
import 'kategori_state.dart';

class KategoriCubit extends Cubit<KategoriState> {
  final ApiService _api;

  KategoriCubit(this._api) : super(const KategoriInitial());

  Future<void> loadKategoris() async {
    emit(const KategoriLoading());
    try {
      final items = await _api.getKategoris();
      emit(KategoriLoaded(items));
    } catch (e) {
      emit(KategoriError(e.toString()));
    }
  }

  Future<String?> createKategori({
    required String token,
    required String namaKategori,
    String? deskripsi,
  }) async {
    emit(const KategoriLoading());
    try {
      await _api.createKategori(
        token: token,
        namaKategori: namaKategori,
        deskripsi: deskripsi,
      );
      final items = await _api.getKategoris();
      emit(KategoriLoaded(items));
      return null;
    } catch (e) {
      final msg = e.toString();
      emit(KategoriError(msg));
      return msg;
    }
  }

  Future<String?> deleteKategori({
    required String token,
    required int id,
  }) async {
    emit(const KategoriLoading());
    try {
      await _api.deleteKategori(token: token, id: id);
      final items = await _api.getKategoris();
      emit(KategoriLoaded(items));
      return null;
    } catch (e) {
      final msg = e.toString();
      emit(KategoriError(msg));
      return msg;
    }
  }
}
