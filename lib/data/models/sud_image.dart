import 'package:equatable/equatable.dart';

/// Entrada de imagen de inspiración SUD.
///
/// Cada imagen tiene una URL remota (servida por trivialm.elnodo.cc en
/// `/normal/`) y, opcionalmente, una etiqueta que ayuda a contextualizarla
/// (categoría). Para esta app solo se usa la URL completa.
class SudImage extends Equatable {
  const SudImage({
    required this.id,
    required this.title,
    required this.url,
    this.category,
  });

  final String id;
  final String title;
  final String url;
  final String? category;

  factory SudImage.fromManifest(Map<String, dynamic> json) {
    final image = (json['image'] as Map?)?.cast<String, dynamic>() ?? const {};
    final url = (image['url'] ?? image['thumbnail'] ?? '').toString();
    return SudImage(
      id: (json['id'] ?? url).toString(),
      title: (json['title'] ?? '').toString(),
      url: url,
      category: json['category']?.toString(),
    );
  }

  @override
  List<Object?> get props => [id, title, url, category];
}