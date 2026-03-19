import 'package:flutter/material.dart';
import 'widgets/movie_list_view.dart';
import 'widgets/movie_search_bar.dart';
import 'widgets/movie_sort_dropdown.dart';

/// 映画リストのメイン画面
/// コンポーネント分割により、各子ウィジェットが必要な状態のみwatchする
/// このページ自体は状態をwatchしないため、子の状態変更で再描画されない
class MovieListPage extends StatelessWidget {
  const MovieListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('映画評価アプリ'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Column(
        children: [
          // 検索バー（searchQueryのみwatch）
          MovieSearchBar(),

          // ソート選択（sortOrder, isReorderDisabledのみwatch）
          MovieSortDropdown(),

          // 映画リスト（displayMovies, isReorderDisabledのみwatch）
          Expanded(
            child: MovieListView(),
          ),
        ],
      ),
    );
  }
}
