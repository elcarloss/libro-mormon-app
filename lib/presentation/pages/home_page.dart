import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/share_helper.dart';
import '../blocs/home_cubit.dart';
import '../widgets/empty_state.dart';
import '../widgets/scripture_with_image_card.dart';
import '../widgets/section_header.dart';

/// Pantalla principal con 15 escrituras + imágenes SUD.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final shareHelper = ShareHelper();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () async {
              cubit.add(const HomeRefreshed());
              await cubit.stream.firstWhere(
                (s) => s.status != HomeStatus.loading,
              );
            },
            child: _buildBody(context, state, shareHelper),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    HomeState state,
    ShareHelper shareHelper,
  ) {
    if (state.status == HomeStatus.loading && state.verses.isEmpty) {
      return const _SliverScaffold(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      );
    }

    if (state.status == HomeStatus.failure && state.verses.isEmpty) {
      return _SliverScaffold(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              icon: Icons.cloud_off_outlined,
              title: 'Sin conexión',
              message: state.errorMessage ??
                  'No se pudo cargar el contenido. Verifica que el servidor esté accesible.',
              action: FilledButton.icon(
                onPressed: () =>
                    context.read<HomeCubit>().add(const HomeStarted()),
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ),
          ),
        ],
      );
    }

    return _SliverScaffold(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.only(bottom: 24),
          sliver: SliverList.builder(
            itemCount: state.verses.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return SectionHeader(
                  title: '15 escrituras, una por libro',
                  subtitle:
                      'Cada tarjeta muestra un versículo destacado del Libro de Mormón con una imagen de inspiración SUD.',
                  trailing: IconButton.filledTonal(
                    tooltip: 'Cambiar imágenes',
                    icon: const Icon(Icons.shuffle),
                    onPressed: () => context
                        .read<HomeCubit>()
                        .add(const HomeRerollImages()),
                  ),
                );
              }
              final entry = state.verses[index - 1];
              return ScriptureWithImageCard(
                key: ValueKey(
                  'home-${entry.verse.libroSlug}-${entry.image?.id ?? 'noimg'}',
                ),
                verse: entry.verse,
                image: entry.image,
                onShare: () => shareHelper.shareVerse(
                  verse: entry.verse,
                  image: entry.image,
                ),
                onTap: () => shareHelper.openVerseUrl(entry.verse),
              );
            },
          ),
        ),
        if (state.errorMessage != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Theme.of(context)
                    .colorScheme
                    .errorContainer
                    .withValues(alpha: 0.6),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    state.errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// AppBar grande + CustomScrollView común.
class _SliverScaffold extends StatelessWidget {
  const _SliverScaffold({required this.slivers});
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverAppBar.large(
          floating: true,
          snap: true,
          title: const Text('Libro de Mormón'),
          actions: [
            IconButton(
              tooltip: 'Acerca de',
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Libro de Mormón',
                  applicationVersion: '1.0.0',
                  applicationLegalese:
                      'Texto del canon vía API REST local. Imágenes SUD vía inspiracion_sud.',
                  children: const [
                    SizedBox(height: 12),
                    Text(
                      'App no oficial hecha por la comunidad para el '
                      'devocional diario. No afiliada a La Iglesia de '
                      'Jesucristo de los Santos de los Últimos Días.',
                    ),
                  ],
                );
              },
            ),
            const SizedBox(width: 4),
          ],
        ),
        ...slivers,
      ],
    );
  }
}