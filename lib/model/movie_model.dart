import 'package:flutter/material.dart';

@immutable
class MovieModel {
  final int id;
  final String title;
  final int score;

  const MovieModel({
    required this.id,
    required this.title,
    required this.score,
  });

  @override
  String toString() {
    return 'MovieModel(id: $id, title: $title, score: $score)';
  }

  // copyWith method for creating a new instance with modified fields
  MovieModel copyWith({
    int? id,
    String? title,
    int? score,
  }) {
    return MovieModel(
      id: id ?? this.id,
      title: title ?? this.title,
      score: score ?? this.score,
    );
  }
}