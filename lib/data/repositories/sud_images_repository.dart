import 'dart:math';

import '../datasources/sud_images_datasource.dart';
import '../models/sud_image.dart';

/// Repositorio de imágenes de inspiración SUD.
abstract class SudImagesRepository {
  Future<List<SudImage>> getAll();
  Future<SudImage?> getRandom({Random? random});
  Future<List<SudImage>> refresh();
}

class SudImagesRepositoryImpl implements SudImagesRepository {
  SudImagesRepositoryImpl(this._ds);

  final SudImagesDataSource _ds;
  List<SudImage>? _cached;

  @override
  Future<List<SudImage>> getAll() async {
    _cached ??= await _ds.fetchAll();
    return _cached!;
  }

  @override
  Future<SudImage?> getRandom({Random? random}) async {
    final all = await getAll();
    if (all.isEmpty) return null;
    final r = random ?? Random();
    return all[r.nextInt(all.length)];
  }

  @override
  Future<List<SudImage>> refresh() async {
    _cached = await _ds.fetchAll();
    return _cached!;
  }
}