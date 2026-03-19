// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 映画リストのNotifier
/// riverpod_generatorで自動生成

@ProviderFor(MovieListNotifier)
final movieListProvider = MovieListNotifierProvider._();

/// 映画リストのNotifier
/// riverpod_generatorで自動生成
final class MovieListNotifierProvider
    extends $NotifierProvider<MovieListNotifier, MovieListState> {
  /// 映画リストのNotifier
  /// riverpod_generatorで自動生成
  MovieListNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieListNotifierHash();

  @$internal
  @override
  MovieListNotifier create() => MovieListNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MovieListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MovieListState>(value),
    );
  }
}

String _$movieListNotifierHash() => r'a8af01714e6b77f5dfd4b04e38e133f3ad795926';

/// 映画リストのNotifier
/// riverpod_generatorで自動生成

abstract class _$MovieListNotifier extends $Notifier<MovieListState> {
  MovieListState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<MovieListState, MovieListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MovieListState, MovieListState>,
              MovieListState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
