import 'package:flutter/foundation.dart';
import 'movie_model.dart';

/// ソート順の列挙型
enum SortOrder {
  none, // ソートなし
  ascending, // 昇順（低い順）
  descending, // 降順（高い順）
}

/// 映画リストのUI State
/// immutableな状態クラスで、派生状態はgetterで計算
@immutable
class MovieListState {
  final List<MovieModel> movies;
  final String searchQuery;
  final SortOrder sortOrder;

  const MovieListState({
    required this.movies,
    this.searchQuery = '',
    this.sortOrder = SortOrder.none,
  });

  /// 表示用の映画リスト（検索・ソート適用済み）
  List<MovieModel> get displayMovies {
    List<MovieModel> result = List.from(movies);

    // 検索フィルタ適用
    if (searchQuery.isNotEmpty) {
      result = result.where((movie) {
        return movie.title.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    // ソート適用
    if (sortOrder == SortOrder.ascending) {
      result.sort((a, b) => a.score.compareTo(b.score));
    } else if (sortOrder == SortOrder.descending) {
      result.sort((a, b) => b.score.compareTo(a.score));
    }

    return result;
  }

  /// ドラッグ並び替えが無効かどうか
  bool get isReorderDisabled =>
      searchQuery.isNotEmpty || sortOrder != SortOrder.none;

  /// copyWithパターンでimmutableに更新
  MovieListState copyWith({
    List<MovieModel>? movies,
    String? searchQuery,
    SortOrder? sortOrder,
  }) {
    return MovieListState(
      movies: movies ?? this.movies,
      searchQuery: searchQuery ?? this.searchQuery,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
