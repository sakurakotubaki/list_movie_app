import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/movie_list_provider.dart';

/// 検索バーコンポーネント
/// searchQueryの変更時のみ再描画される
class MovieSearchBar extends ConsumerStatefulWidget {
  const MovieSearchBar({super.key});

  @override
  ConsumerState<MovieSearchBar> createState() => _MovieSearchBarState();
}

class _MovieSearchBarState extends ConsumerState<MovieSearchBar> {
  // TextEditingControllerはローカルで管理（UI一時状態）
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // selectでsearchQueryのみwatch（他の状態変更では再描画されない）
    final searchQuery = ref.watch(
      movieListProvider.select((state) => state.searchQuery),
    );

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          ref.read(movieListProvider.notifier).updateSearchQuery(value);
        },
        decoration: InputDecoration(
          hintText: '映画を検索...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    ref
                        .read(movieListProvider.notifier)
                        .updateSearchQuery('');
                  },
                )
              : null,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
