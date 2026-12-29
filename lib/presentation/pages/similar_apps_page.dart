import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/section_header.dart';

/// Pantalla "Aplicaciones similares".
class SimilarAppsPage extends StatelessWidget {
  const SimilarAppsPage({super.key});

  static const List<_SimilarApp> _apps = [
    _SimilarApp(
      name: 'Biblioteca del Evangelio',
      developer: 'La Iglesia de Jesucristo de los Santos de los Últimos Días',
      description:
          'App oficial con todas las escrituras, himnos, discursos de conferencia y manuales.',
      icon: Icons.menu_book,
      color: Color(0xFF2E5C8A),
      webUrl:
          'https://play.google.com/store/apps/details?id=org.lds.scripturetronic',
    ),
    _SimilarApp(
      name: 'Libro de Mormón',
      developer: 'La Iglesia de Jesucristo de los Santos de los Últimos Días',
      description:
          'Volumen independiente del Libro de Mormón, en español y otros idiomas, con marcadores.',
      icon: Icons.book,
      color: Color(0xFF4A7D3A),
      webUrl: 'https://play.google.com/store/apps/details?id=org.lds.bom',
    ),
    _SimilarApp(
      name: 'Inspiración SUD',
      developer: 'Proyecto hermano',
      description:
          'Imágenes y frases inspiradoras SUD para compartir cada día. Misma línea visual y espiritual.',
      icon: Icons.image_outlined,
      color: Color(0xFFB45F1B),
      webUrl: 'https://trivialm.elnodo.cc/inspirations.json',
    ),
    _SimilarApp(
      name: 'Himnos SUD',
      developer: 'Comunidad SUD',
      description:
          'Colección de himnos de La Iglesia de Jesucristo con audio y letras para acompañar el devocional.',
      icon: Icons.music_note_outlined,
      color: Color(0xFF6E3A8A),
      webUrl: 'https://www.churchofjesuschrist.org/study/hymns?lang=spa',
    ),
    _SimilarApp(
      name: 'Conference SUD',
      developer: 'La Iglesia de Jesucristo de los Santos de los Últimos Días',
      description:
          'Conferencia General semestral en vivo y a pedido, con discursos en video, audio y texto.',
      icon: Icons.live_tv_outlined,
      color: Color(0xFF2E5C8A),
      webUrl:
          'https://play.google.com/store/apps/details?id=org.lds.generalconference',
    ),
    _SimilarApp(
      name: 'Mormon Channel',
      developer: 'La Iglesia de Jesucristo de los Santos de los Últimos Días',
      description:
          'Música, podcasts y transmisiones en vivo con contenido del evangelio en español.',
      icon: Icons.radio_outlined,
      color: Color(0xFFB45F1B),
      webUrl: 'https://www.mormonchannel.org/',
    ),
  ];

  Future<void> _open(BuildContext context, _SimilarApp app) async {
    final messenger = ScaffoldMessenger.of(context);
    final webUri = Uri.tryParse(app.webUrl);
    if (webUri == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el enlace.')),
      );
      return;
    }
    final launched = await launchUrl(
      webUri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el enlace.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Aplicaciones similares')),
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: _apps.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const SectionHeader(
              title: 'Otras apps que te pueden gustar',
              subtitle:
                  'Aplicaciones oficiales y proyectos hermanos para seguir fortaleciendo tu fe.',
            );
          }
          final app = _apps[index - 1];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: app.color.withValues(alpha: 0.15),
                child: Icon(app.icon, color: app.color),
              ),
              title: Text(
                app.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.description,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      app.developer,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: const Icon(Icons.open_in_new),
              onTap: () => _open(context, app),
            ),
          );
        },
      ),
    );
  }
}

class _SimilarApp {
  const _SimilarApp({
    required this.name,
    required this.developer,
    required this.description,
    required this.icon,
    required this.color,
    required this.webUrl,
  });

  final String name;
  final String developer;
  final String description;
  final IconData icon;
  final Color color;
  final String webUrl;
}