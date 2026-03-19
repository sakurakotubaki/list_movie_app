import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/dummy_movies.dart';
import '../model/movie_list_state.dart';
import '../model/movie_model.dart';

part 'movie_list_provider.g.dart';

/// 映画リストのNotifier
/// riverpod_generatorで自動生成
@riverpod
class MovieListNotifier extends _$MovieListNotifier {
  @override
  MovieListState build() {
    // 初期状態: ダミーデータをコピーして設定
    return MovieListState(
      movies: List.from(dummyMovies),
    );
  }

  /// 検索クエリを更新
  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  /// ソート順を更新
  void updateSortOrder(SortOrder order) {
    state = state.copyWith(sortOrder: order);
  }

  /// ドラッグ並び替え
  void reorder(int oldIndex, int newIndex) {
    // ReorderableListViewの仕様: 下に移動する場合はnewIndexを調整
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final movies = List<MovieModel>.from(state.movies);
    final movie = movies.removeAt(oldIndex);
    movies.insert(newIndex, movie);

    state = state.copyWith(movies: movies);
  }
}
