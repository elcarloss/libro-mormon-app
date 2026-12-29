import 'package:equatable/equatable.dart';

/// Modelo que representa un versículo aleatorio del Libro de Mormón
/// proveniente del endpoint `/api/one_per_book`.
///
/// Cada libro del canon (1 Nefi … Moroni) expone un versículo
/// "destacado" con su referencia y URL canónica a churchofjesuschrist.org.
class ScriptureVerse extends Equatable {
  const ScriptureVerse({
    required this.abreviacion,
    required this.libro,
    required this.libroSlug,
    required this.referencia,
    required this.sumario,
    required this.texto,
    required this.url,
  });

  final String abreviacion;
  final String libro;
  final String libroSlug;
  final String referencia;
  final String sumario;
  final String texto;
  final String url;

  factory ScriptureVerse.fromJson(Map<String, dynamic> json) {
    return ScriptureVerse(
      abreviacion: (json['abreviacion'] ?? '').toString(),
      libro: (json['libro'] ?? '').toString(),
      libroSlug: (json['libro_slug'] ?? '').toString(),
      referencia: (json['referencia'] ?? '').toString(),
      sumario: (json['sumario'] ?? '').toString(),
      texto: (json['texto'] ?? '').toString(),
      url: (json['url'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'abreviacion': abreviacion,
        'libro': libro,
        'libro_slug': libroSlug,
        'referencia': referencia,
        'sumario': sumario,
        'texto': texto,
        'url': url,
      };

  @override
  List<Object?> get props => [
        abreviacion,
        libro,
        libroSlug,
        referencia,
        sumario,
        texto,
        url,
      ];
}