import 'package:flutter/material.dart';
import '../../model/movie_model.dart';

/// 映画リストの各アイテムを表示するウィジェット
class MovieListTile extends StatelessWidget {
  final MovieModel movie;
  final bool showDragHandle;
  final int index;

  const MovieListTile({
    super.key,
    required this.movie,
    required this.showDragHandle,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text('${movie.id}'),
      ),
      title: Text(movie.title),
      subtitle: _BuildStarRating(movie: movie),
      trailing: showDragHandle
          ? ReorderableDragStartListener(
              index: index,
              child: const Icon(Icons.drag_handle),
            )
          : null,
    );
  }

  /// 星評価を表示（score分だけ塗りつぶし星、残りは空の星）
  // Widget _buildStarRating() {
  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: List.generate(5, (i) {
  //       return Icon(
  //         i < movie.score ? Icons.star : Icons.star_border,
  //         color: Colors.amber,
  //         size: 16,
  //       );
  //     }),
  //   );
  // }
}

class _BuildStarRating extends StatelessWidget {
  const _BuildStarRating({
    required this.movie,
  });

  final MovieModel movie;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < movie.score ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }
}