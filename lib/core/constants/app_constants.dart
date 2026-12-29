/// Constantes globales de la aplicación Libro de Mormón.
class AppConstants {
  AppConstants._();

  /// Información de la aplicación
  static const String appName = 'Versículo diario del Libro de Mormón';
  static const String appSubtitle = 'Escrituras e inspiración SUD';
  static const String appVersion = '1.0.0';

  /// URL base del API del Libro de Mormón.
  static const String apiBaseUrl = 'http://172.16.1.250:8000';

  /// URL del listado de imágenes SUD de inspiracion_sud.
  /// Si está vacío, se usa la lista embebida en assets/data.
  static const String sudImagesManifestUrl =
      'https://trivialm.elnodo.cc/inspirations.json';

  /// URL pública de las imágenes (raíz del servidor donde están alojadas).
  static const String sudImagesBaseUrl = 'https://trivialm.elnodo.cc/normal/';

  /// Timeouts de red (en segundos)
  static const int connectionTimeout = 5;
  static const int receiveTimeout = 10;

  /// URL externas
  static const String churchOfJesusChristUrl =
      'https://www.churchofjesuschrist.org/study/scriptures/bofm?lang=spa';

  /// Animaciones
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
}