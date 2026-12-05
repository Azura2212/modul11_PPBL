import '../models/kategori.dart';

abstract class KategoriState {
  const KategoriState();
}

class KategoriInitial extends KategoriState {
  const KategoriInitial();
}

class KategoriLoading extends KategoriState {
  const KategoriLoading();
}

class KategoriLoaded extends KategoriState {
  final List<Kategori> kategoris;

  const KategoriLoaded(this.kategoris);
}

class KategoriError extends KategoriState {
  final String message;

  const KategoriError(this.message);
}
