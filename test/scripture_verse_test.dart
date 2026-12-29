import 'package:flutter_test/flutter_test.dart';
import 'package:libro_mormon_app/data/models/scripture_verse.dart';

void main() {
  group('ScriptureVerse.fromJson', () {
    test('parsea correctamente un versículo real del API', () {
      final json = {
        'abreviacion': 'Alma',
        'libro': 'Alma',
        'libro_slug': 'alma',
        'referencia': 'Alma 32:21',
        'sumario': 'Resumen del capítulo.',
        'texto': 'Texto de prueba.',
        'url': 'https://www.churchofjesuschrist.org/study/scriptures/bofm/alma/32.21?lang=spa',
      };
      final verse = ScriptureVerse.fromJson(json);
      expect(verse.abreviacion, 'Alma');
      expect(verse.libro, 'Alma');
      expect(verse.libroSlug, 'alma');
      expect(verse.referencia, 'Alma 32:21');
      expect(verse.texto, 'Texto de prueba.');
    });

    test('tolera campos faltantes devolviendo strings vacíos', () {
      final verse = ScriptureVerse.fromJson(const {});
      expect(verse.libro, '');
      expect(verse.libroSlug, '');
      expect(verse.referencia, '');
      expect(verse.texto, '');
      expect(verse.url, '');
    });
  });

  test('Equatable: dos versículos con los mismos campos son iguales', () {
    final a = ScriptureVerse(
      abreviacion: 'Mos.',
      libro: 'Mosíah',
      libroSlug: 'mosiah',
      referencia: 'Mos. 5:7',
      sumario: 's',
      texto: 't',
      url: 'u',
    );
    final b = ScriptureVerse(
      abreviacion: 'Mos.',
      libro: 'Mosíah',
      libroSlug: 'mosiah',
      referencia: 'Mos. 5:7',
      sumario: 's',
      texto: 't',
      url: 'u',
    );
    expect(a, equals(b));
  });
}