import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../model/movie_list_state.dart';
import '../../providers/movie_list_provider.dart';

/// ソート選択コンポーネント
/// sortOrderとisReorderDisabledの変更時のみ再描画される
class MovieSortDropdown extends ConsumerWidget {
  const MovieSortDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // selectで必要な状態のみwatch
    final sortOrder = ref.watch(
      movieListProvider.select((state) => state.sortOrder),
    );
    final isReorderDisabled = ref.watch(
      movieListProvider.select((state) => state.isReorderDisabled),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          const Text('スコア順: '),
          DropdownButton<SortOrder>(
            value: sortOrder,
            onChanged: (order) {
              if (order != null) {
                ref
                    .read(movieListProvider.notifier)
                    .updateSortOrder(order);
              }
            },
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
          if (isReorderDisabled)
            const Text(
              'ドラッグ無効',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
        ],
      ),
    );
  }
}
