import 'package:flutter_test/flutter_test.dart';
import 'package:libro_mormon_app/data/models/sud_image.dart';

void main() {
  group('SudImage.fromManifest', () {
    test('parsea un item del manifest de trivialm.elnodo.cc', () {
      final json = {
        'id': 'faith-aceptarnormalidad',
        'title': 'aceptarnormalidad',
        'image': {
          'url': 'https://trivialm.elnodo.cc/normal/aceptarnormalidad.jpg',
        },
        'category': 'inspiracion',
      };
      final img = SudImage.fromManifest(json);
      expect(img.id, 'faith-aceptarnormalidad');
      expect(img.url, 'https://trivialm.elnodo.cc/normal/aceptarnormalidad.jpg');
      expect(img.category, 'inspiracion');
    });

    test('usa la url de image.thumbnail si está presente', () {
      final json = {
        'id': 'x',
        'title': 'x',
        'image': {
          'url': 'https://trivialm.elnodo.cc/normal/x.jpg',
          'thumbnail': 'https://trivialm.elnodo.cc/normal/x_thumb.jpg',
        },
      };
      final img = SudImage.fromManifest(json);
      expect(img.url, 'https://trivialm.elnodo.cc/normal/x.jpg');
    });

    test('tolera image ausente', () {
      final json = {'id': 'y', 'title': 'y'};
      final img = SudImage.fromManifest(json);
      expect(img.url, '');
    });
  });
}