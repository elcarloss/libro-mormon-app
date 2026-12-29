import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/scripture_verse.dart';
import '../../data/models/sud_image.dart';
import '../../data/repositories/scripture_repository.dart';
import '../../data/repositories/sud_images_repository.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.verses = const [],
    this.errorMessage,
  });

  final HomeStatus status;
  final List<ScriptureWithImage> verses;
  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<ScriptureWithImage>? verses,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      verses: verses ?? this.verses,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, verses, errorMessage];
}

class ScriptureWithImage extends Equatable {
  const ScriptureWithImage({required this.verse, this.image});
  final ScriptureVerse verse;
  final SudImage? image;

  @override
  List<Object?> get props => [verse, image];
}

sealed class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => const [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}

class HomeRerollImages extends HomeEvent {
  const HomeRerollImages();
}

class HomeCubit extends Bloc<HomeEvent, HomeState> {
  HomeCubit({
    required ScriptureRepository scriptures,
    required SudImagesRepository images,
  })  : _scriptures = scriptures,
        _images = images,
        super(const HomeState()) {
    on<HomeStarted>(_onStarted);
    on<HomeRefreshed>(_onRefreshed);
    on<HomeRerollImages>(_onRerollImages);
  }

  final ScriptureRepository _scriptures;
  final SudImagesRepository _images;

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    await _load(emit, refreshImages: false);
  }

  Future<void> _onRefreshed(
    HomeRefreshed event,
    Emitter<HomeState> emit,
  ) async {
    await _load(emit, refreshImages: true);
  }

  Future<void> _onRerollImages(
    HomeRerollImages event,
    Emitter<HomeState> emit,
  ) async {
    if (state.verses.isEmpty) return;
    emit(state.copyWith(status: HomeStatus.loading, clearError: true));
    final enriched = await _attachImages(
      state.verses.map((e) => e.verse).toList(growable: false),
    );
    emit(state.copyWith(
      status: HomeStatus.success,
      verses: enriched,
      clearError: true,
    ),);
  }

  Future<void> _load(
    Emitter<HomeState> emit, {
    required bool refreshImages,
  }) async {
    emit(state.copyWith(status: HomeStatus.loading, clearError: true));
    try {
      if (refreshImages) {
        await _images.refresh();
      } else {
        await _images.getAll();
      }
      final verses = await _scriptures.getOnePerBook();
      final enriched = await _attachImages(verses);
      emit(state.copyWith(
        status: HomeStatus.success,
        verses: enriched,
        clearError: true,
      ),);
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.failure,
        errorMessage: e.toString(),
      ),);
    }
  }

  Future<List<ScriptureWithImage>> _attachImages(
    List<ScriptureVerse> verses,
  ) async {
    final out = <ScriptureWithImage>[];
    for (final v in verses) {
      SudImage? img;
      try {
        img = await _images.getRandom();
      } catch (_) {
        img = null;
      }
      out.add(ScriptureWithImage(verse: v, image: img));
    }
    return out;
  }
}