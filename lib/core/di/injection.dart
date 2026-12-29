import 'package:flutter/widgets.dart';

import '../../data/datasources/scripture_api_client.dart';
import '../../data/datasources/sud_images_datasource.dart';
import '../../data/repositories/scripture_repository.dart';
import '../../data/repositories/sud_images_repository.dart';

/// Contenedor de dependencias minimalista (Service Locator).
class AppDependencies {
  AppDependencies({
    required this.scriptureRepository,
    required this.sudImagesRepository,
    required this.scriptureApiClient,
    required this.sudImagesDataSource,
  });

  final ScriptureRepository scriptureRepository;
  final SudImagesRepository sudImagesRepository;
  final ScriptureApiClient scriptureApiClient;
  final SudImagesDataSource sudImagesDataSource;

  factory AppDependencies.bootstrap() {
    final apiClient = ScriptureApiClient();
    final imagesDs = SudImagesDataSourceImpl();
    return AppDependencies(
      scriptureApiClient: apiClient,
      sudImagesDataSource: imagesDs,
      scriptureRepository: ScriptureRepositoryImpl(apiClient),
      sudImagesRepository: SudImagesRepositoryImpl(imagesDs),
    );
  }
}

class AppDependenciesScope extends InheritedWidget {
  const AppDependenciesScope({
    super.key,
    required this.deps,
    required super.child,
  });

  final AppDependencies deps;

  static AppDependencies of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppDependenciesScope>();
    assert(scope != null, 'AppDependenciesScope no encontrado en el árbol');
    return scope!.deps;
  }

  @override
  bool updateShouldNotify(AppDependenciesScope oldWidget) =>
      deps != oldWidget.deps;
}