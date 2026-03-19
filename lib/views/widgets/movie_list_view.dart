import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../model/movie_model.dart';
import '../../providers/movie_list_provider.dart';
import 'movie_list_tile.dart';

/// 映画リスト表示コンポーネント
/// displayMoviesとisReorderDisabledの変更時のみ再描画される
class MovieListView extends ConsumerWidget {
  const MovieListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // selectで必要な状態のみwatch
    final displayMovies = ref.watch(
      movieListProvider.select((state) => state.displayMovies),
    );
    final isReorderDisabled = ref.watch(
      movieListProvider.select((state) => state.isReorderDisabled),
    );

    if (displayMovies.isEmpty) {
      return const Center(
        child: Text('映画が見つかりません'),
      );
    }

    // 検索・ソート中はドラッグ無効（通常のListView）
    if (isReorderDisabled) {
      return _buildListView(displayMovies);
    }

    // 通常時はドラッグ可能（ReorderableListView）
    return _buildReorderableListView(ref, displayMovies);
  }

  /// 通常のListView（ドラッグ無効時）
  Widget _buildListView(List<MovieModel> movies) {
    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        return MovieListTile(
          key: ValueKey(movies[index].id),
          movie: movies[index],
          showDragHandle: false,
          index: index,
        );
      },
    );
  }

  /// ReorderableListView（ドラッグ可能時）
  Widget _buildReorderableListView(WidgetRef ref, List<MovieModel> movies) {
    return ReorderableListView.builder(
      itemCount: movies.length,
      onReorder: (oldIndex, newIndex) {
        ref.read(movieListProvider.notifier).reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, index) {
        return MovieListTile(
          key: ValueKey(movies[index].id),
          movie: movies[index],
          showDragHandle: true,
          index: index,
        );
      },
    );
  }
}
