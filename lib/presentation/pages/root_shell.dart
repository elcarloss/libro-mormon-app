import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/di/injection.dart';
import '../blocs/home_cubit.dart';
import 'about_page.dart';
import 'home_page.dart';
import 'similar_apps_page.dart';

/// Pantalla raíz con barra de navegación inferior.
class RootShell extends StatelessWidget {
  const RootShell({super.key});

  @override
  Widget build(BuildContext context) {
    final deps = AppDependenciesScope.of(context);
    return BlocProvider<HomeCubit>(
      create: (_) => HomeCubit(
        scriptures: deps.scriptureRepository,
        images: deps.sudImagesRepository,
      )..add(const HomeStarted()),
      child: const _RootShellView(),
    );
  }
}

class _RootShellView extends StatefulWidget {
  const _RootShellView();

  @override
  State<_RootShellView> createState() => _RootShellViewState();
}

class _RootShellViewState extends State<_RootShellView> {
  int _index = 0;

  static const List<Widget> _pages = [
    HomePage(),
    SimilarAppsPage(),
    AboutPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_outlined),
            selectedIcon: Icon(Icons.apps),
            label: 'Similares',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Acerca de',
          ),
        ],
      ),
    );
  }
}