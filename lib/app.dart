import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/root_shell.dart';

/// Widget raíz de la app Libro de Mormón.
class LibroMormonApp extends StatelessWidget {
  const LibroMormonApp({super.key, required this.deps});

  final AppDependencies deps;

  @override
  Widget build(BuildContext context) {
    return AppDependenciesScope(
      deps: deps,
      child: MaterialApp(
        title: 'Libro de Mormón',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.system,
        home: const RootShell(),
      ),
    );
  }
}