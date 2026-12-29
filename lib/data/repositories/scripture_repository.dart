import '../datasources/scripture_api_client.dart';
import '../models/scripture_verse.dart';

/// Repositorio que expone el versículo "destacado" de cada libro del
/// Libro de Mormón. Es la fuente principal de datos de la pantalla
/// inicial: 15 escrituras, una por libro.
abstract class ScriptureRepository {
  Future<List<ScriptureVerse>> getOnePerBook();
}

class ScriptureRepositoryImpl implements ScriptureRepository {
  ScriptureRepositoryImpl(this._client);

  final ScriptureApiClient _client;

  @override
  Future<List<ScriptureVerse>> getOnePerBook() async {
    final raw = await _client.getOnePerBook();
    return raw
        .whereType<Map<String, dynamic>>()
        .map(ScriptureVerse.fromJson)
        .toList(growable: false);
  }
}