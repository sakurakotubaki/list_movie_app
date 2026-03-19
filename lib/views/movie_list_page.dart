import 'package:flutter/material.dart';
import '../data/dummy_movies.dart';
import '../model/movie_model.dart';
import 'widgets/movie_list_tile.dart';

/// ソート順の列挙型
enum SortOrder {
  none, // ソートなし
  ascending, // 昇順（低い順）
  descending, // 降順（高い順）
}

/// 映画リストのメイン画面
class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  // 元データ（並び替え時のみ変更）
  List<MovieModel> _movies = [];

  // 検索クエリ
  String _searchQuery = '';

  // ソート順
  SortOrder _sortOrder = SortOrder.none;

  // 検索用のTextEditingController
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // ダミーデータをコピーして初期化
    _movies = List.from(dummyMovies);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// 表示用の映画リスト（検索・ソート適用済み）
  /// 学習ポイント: 計算プロパティで派生状態を管理
  List<MovieModel> get _displayMovies {
    List<MovieModel> result = List.from(_movies);

    // 検索フィルタ適用
    // 学習ポイント: indexOf で部分一致検索
    if (_searchQuery.isNotEmpty) {
      result = result.where((movie) {
        // toLowerCase() で大文字小文字を区別しない
        return movie.title.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // ソート適用
    // 学習ポイント: List.sort() と compareTo
    if (_sortOrder == SortOrder.ascending) {
      result.sort((a, b) => a.score.compareTo(b.score));
    } else if (_sortOrder == SortOrder.descending) {
      result.sort((a, b) => b.score.compareTo(a.score));
    }

    return result;
  }

  /// ドラッグ並び替えが無効かどうか
  /// 検索中またはソート中は無効
  bool get _isReorderDisabled =>
      _searchQuery.isNotEmpty || _sortOrder != SortOrder.none;

  /// 検索クエリ変更時のコールバック
  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  /// ソート順変更時のコールバック
  void _onSortChanged(SortOrder? order) {
    if (order != null) {
      setState(() {
        _sortOrder = order;
      });
    }
  }

  /// ドラッグ並び替え時のコールバック
  /// 学習ポイント: removeAt + insert でリストの順序を変更
  void _onReorder(int oldIndex, int newIndex) {
    // ReorderableListViewの仕様: 下に移動する場合はnewIndexを調整
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    setState(() {
      final movie = _movies.removeAt(oldIndex);
      _movies.insert(newIndex, movie);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('映画評価アプリ'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // 検索バー
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: '映画を検索...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
            ),
          ),

          // ソート選択
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                const Text('スコア順: '),
                DropdownButton<SortOrder>(
                  value: _sortOrder,
                  onChanged: _onSortChanged,
                  items: const [
                    DropdownMenuItem(
                      value: SortOrder.none,
                      child: Text('なし'),
                    ),
                    DropdownMenuItem(
                      value: SortOrder.ascending,
                      child: Text('低い順'),
                    ),
                    DropdownMenuItem(
                      value: SortOrder.descending,
                      child: Text('高い順'),
                    ),
                  ],
                ),
                const Spacer(),
                // 並び替え無効時のメッセージ
                if (_isReorderDisabled)
                  const Text(
                    'ドラッグ無効',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
              ],
            ),
          ),

          // 映画リスト
          Expanded(
            child: _buildMovieList(),
          ),
        ],
      ),
    );
  }

  /// 映画リストを構築
  /// 検索・ソート中は通常のListView、それ以外はReorderableListView
  Widget _buildMovieList() {
    final displayList = _displayMovies;

    if (displayList.isEmpty) {
      return const Center(
        child: Text('映画が見つかりません'),
      );
    }

    // 検索・ソート中はドラッグ無効（通常のListView）
    if (_isReorderDisabled) {
      return ListView.builder(
        itemCount: displayList.length,
        itemBuilder: (context, index) {
          return MovieListTile(
            key: ValueKey(displayList[index].id),
            movie: displayList[index],
            showDragHandle: false,
            index: index,
          );
        },
      );
    }

    // 通常時はドラッグ可能（ReorderableListView）
    return ReorderableListView.builder(
      itemCount: displayList.length,
      onReorder: _onReorder,
      itemBuilder: (context, index) {
        return MovieListTile(
          key: ValueKey(displayList[index].id),
          movie: displayList[index],
          showDragHandle: true,
          index: index,
        );
      },
    );
  }
}
