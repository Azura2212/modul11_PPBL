import '../models/laporan.dart';

abstract class LaporanState {
  const LaporanState();
}

class LaporanInitial extends LaporanState {
  const LaporanInitial();
}

class LaporanLoading extends LaporanState {
  const LaporanLoading();
}

class LaporanLoaded extends LaporanState {
  final List<Laporan> laporans;

  const LaporanLoaded(this.laporans);
}

class LaporanError extends LaporanState {
  final String message;

  const LaporanError(this.message);
}
