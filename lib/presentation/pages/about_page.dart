import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';

/// Pantalla "Acerca de".
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: const [
          _Hero(),
          _Section(title: 'Aplicación'),
          _AppInfoTile(),
          _Section(title: 'Créditos y fuentes'),
          _Credits(),
          _Section(title: 'Enlaces'),
          _Links(),
          _Section(title: 'Privacidad'),
          _Privacy(),
          _Footer(),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.menu_book_rounded,
                  color: theme.colorScheme.onPrimaryContainer,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      AppConstants.appSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Esta aplicación muestra escrituras del Libro de Mormón acompañadas '
            'de imágenes de inspiración SUD. Pensada para el devocional diario '
            'y para compartir mensajes edificantes con familia y amigos.',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _AppInfoTile extends StatelessWidget {
  const _AppInfoTile();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('Versión'),
          subtitle: Text(AppConstants.appVersion),
        ),
        const ListTile(
          leading: Icon(Icons.code),
          title: Text('Desarrollador'),
          subtitle: Text('Comunidad SUD — proyecto independiente y gratuito.'),
        ),
      ],
    );
  }
}

class _Credits extends StatelessWidget {
  const _Credits();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.cloud_outlined),
          title: const Text('Texto del Libro de Mormón'),
          subtitle: Text(
            'Suministrado por el API en ${AppConstants.apiBaseUrl} '
            '(datos publicados por la comunidad en GitHub).',
          ),
          isThreeLine: true,
        ),
        const ListTile(
          leading: Icon(Icons.image_outlined),
          title: Text('Imágenes de inspiración SUD'),
          subtitle: Text(
            'Catálogo de trivialm.elnodo.cc — inspiracion_sud. Las imágenes '
            'son material devocional sin fines de lucro.',
          ),
          isThreeLine: true,
        ),
        const ListTile(
          leading: Icon(Icons.menu_book),
          title: Text('Texto canónico'),
          subtitle: Text(
            'churchofjesuschrist.org/study/scriptures/bofm — Iglesia de '
            'Jesucristo de los Santos de los Últimos Días.',
          ),
          isThreeLine: true,
        ),
      ],
    );
  }
}

class _Links extends StatelessWidget {
  const _Links();

  @override
  Widget build(BuildContext context) {
    Future<void> open(String url) async {
      final uri = Uri.tryParse(url);
      if (uri == null) return;
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }

    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.menu_book_outlined),
          title: const Text('Abrir Libro de Mormón (canon en línea)'),
          subtitle: const Text(
            'churchofjesuschrist.org/study/scriptures/bofm',
          ),
          onTap: () => open(AppConstants.churchOfJesusChristUrl),
        ),
        ListTile(
          leading: const Icon(Icons.cloud_outlined),
          title: const Text('API del Libro de Mormón'),
          subtitle: const Text(AppConstants.apiBaseUrl),
          onTap: () => open(AppConstants.apiBaseUrl),
        ),
      ],
    );
  }
}

class _Privacy extends StatelessWidget {
  const _Privacy();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        ListTile(
          leading: Icon(Icons.lock_outline),
          title: Text('Política de privacidad'),
          subtitle: Text(
            'Esta app no recopila datos personales. Las únicas solicitudes de '
            'red son para obtener el texto del Libro de Mormón y descargar '
            'las imágenes de inspiración.',
          ),
          isThreeLine: true,
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(
        children: [
          Icon(
            Icons.favorite_outline,
            color: theme.colorScheme.primary,
            size: 20,
          ),
          const SizedBox(height: 6),
          Text(
            'Hecho con fe y para la fe.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '© ${DateTime.now().year} Comunidad SUD.',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}