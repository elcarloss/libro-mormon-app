import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/scripture_verse.dart';
import '../../data/models/sud_image.dart';

/// Helper para compartir versículos del Libro de Mormón.
class ShareHelper {
  ShareHelper();

  /// Comparte un versículo **y su imagen** (si está disponible).
  ///
  /// La imagen se descarga a un archivo temporal y se adjunta al share con
  /// el `mimeType` correcto para que apps externas (WhatsApp, Gmail,
  /// Telegram, etc.) la reconozcan como imagen adjunta.
  Future<void> shareVerse({
    required ScriptureVerse verse,
    SudImage? image,
  }) async {
    final body = _buildShareText(verse);

    XFile? imageFile;
    if (image != null && image.url.isNotEmpty) {
      imageFile = await _downloadImageToTemp(image.url);
    }

    if (imageFile != null) {
      await SharePlus.instance.share(
        ShareParams(
          text: body,
          subject: verse.referencia,
          files: [imageFile],
        ),
      );
    } else {
      await SharePlus.instance.share(
        ShareParams(text: body, subject: verse.referencia),
      );
    }
  }

  /// Construye el texto a compartir (sin URL al sitio oficial).
  String _buildShareText(ScriptureVerse verse) {
    final lines = <String>[
      '📖 ${verse.referencia}',
      '',
      '"${verse.texto}"',
    ];
    return lines.join('\n');
  }

  /// Descarga una imagen remota a un archivo temporal y devuelve un [XFile]
  /// con el `mimeType` adecuado para que las apps receptoras la
  /// reconozcan como imagen.
  Future<XFile?> _downloadImageToTemp(String url) async {
    try {
      final cacheManager = DefaultCacheManager();
      final cached = await cacheManager.getFileFromCache(url);
      if (cached != null && await cached.file.exists()) {
        return _wrapAsImage(cached.file, url);
      }
      final file = await _fetchAndSave(url);
      if (file == null) return null;
      return _wrapAsImage(file, url);
    } catch (_) {
      return null;
    }
  }

  /// Envuelve un [File] como [XFile] con `mimeType` y `name` correctos.
  ///
  /// Sin `mimeType`, `share_plus` no puede identificar el adjunto como
  /// imagen y muchas apps (WhatsApp, Gmail) lo descartan.
  XFile _wrapAsImage(File file, String sourceUrl) {
    final ext = _guessExtension(sourceUrl);
    final mime = _mimeFromExtension(ext);
    final displayName = 'verse_${DateTime.now().millisecondsSinceEpoch}.$ext';
    return XFile(
      file.path,
      mimeType: mime,
      name: displayName,
      length: file.lengthSync(),
    );
  }

  /// Descarga la imagen con `http` (gestión de timeouts y Content-Type).
  Future<File?> _fetchAndSave(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 20));
      if (response.statusCode != 200) return null;
      final bytes = response.bodyBytes;
      if (bytes.isEmpty) return null;

      final ext = _guessExtension(
        url,
        contentType: response.headers['content-type'],
      );
      final tempDir = await getTemporaryDirectory();
      final file = File(p.join(tempDir.path, 'verse_${DateTime.now().millisecondsSinceEpoch}.$ext'));
      await file.writeAsBytes(bytes, flush: true);
      return file;
    } catch (_) {
      return null;
    }
  }

  /// Determina la extensión a usar: prioriza la URL, luego el
  /// `Content-Type` y finalmente cae a `jpg`.
  String _guessExtension(String url, {String? contentType}) {
    final fromUrl = _normalizeExt(p.extension(Uri.parse(url).path));
    if (fromUrl != null) return fromUrl;
    if (contentType != null) {
      final ct = contentType.toLowerCase();
      if (ct.contains('png')) return 'png';
      if (ct.contains('webp')) return 'webp';
      if (ct.contains('gif')) return 'gif';
      if (ct.contains('jpeg') || ct.contains('jpg')) return 'jpg';
    }
    return 'jpg';
  }

  String? _normalizeExt(String ext) {
    final clean = ext.toLowerCase().replaceAll('.', '').split('?').first;
    switch (clean) {
      case 'jpg':
      case 'jpeg':
        return 'jpg';
      case 'png':
      case 'webp':
      case 'gif':
        return clean;
      default:
        return null;
    }
  }

  String _mimeFromExtension(String ext) {
    switch (ext) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      case 'jpg':
      default:
        return 'image/jpeg';
    }
  }

  /// Abre la URL canónica en el navegador.
  Future<bool> openVerseUrl(ScriptureVerse verse) async {
    if (verse.url.isEmpty) return false;
    final uri = Uri.tryParse(verse.url);
    if (uri == null) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  /// Abre la página del Libro de Mormón en churchofjesuschrist.org.
  Future<bool> openCanon() async {
    final uri = Uri.parse(AppConstants.churchOfJesusChristUrl);
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}