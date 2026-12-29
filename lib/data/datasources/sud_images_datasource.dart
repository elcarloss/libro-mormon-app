import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;

import '../../core/constants/app_constants.dart';
import '../models/sud_image.dart';

/// Fuente de datos para el catálogo de imágenes de inspiración SUD.
///
/// Estrategia:
/// 1. Intenta descargar el manifest JSON público desde
///    [AppConstants.sudImagesManifestUrl]. Si la respuesta es válida,
///    extrae las URLs y las devuelve.
/// 2. Si la red falla, recurre al manifest embebido en
///    `assets/data/sud_images_sample.json` que contiene una muestra
///    representativa para uso offline / primera ejecución.
abstract class SudImagesDataSource {
  Future<List<SudImage>> fetchAll();
}

class SudImagesDataSourceImpl implements SudImagesDataSource {
  SudImagesDataSourceImpl({HttpClient? client})
      : _client = client ?? HttpClient();

  final HttpClient _client;

  @override
  Future<List<SudImage>> fetchAll() async {
    try {
      final remote = await _fetchRemote();
      if (remote.isNotEmpty) return remote;
    } catch (_) {
      // Silencioso: caemos al manifest embebido.
    }
    return _fetchEmbedded();
  }

  Future<List<SudImage>> _fetchRemote() async {
    final uri = Uri.parse(AppConstants.sudImagesManifestUrl);
    final req = await _client.getUrl(uri);
    req.headers.set('User-Agent', 'libro_mormon_app/1.0');
    final resp = await req.close();
    if (resp.statusCode != 200) return const [];
    final body = await resp.transform(utf8.decoder).join();
    final decoded = jsonDecode(body);
    if (decoded is! List) return const [];
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SudImage.fromManifest)
        .where((img) => img.url.isNotEmpty)
        .toList(growable: false);
  }

  Future<List<SudImage>> _fetchEmbedded() async {
    final raw = await rootBundle.loadString('assets/data/sud_images_sample.json');
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SudImage.fromManifest)
        .where((img) => img.url.isNotEmpty)
        .toList(growable: false);
  }

  void dispose() => _client.close(force: true);
}