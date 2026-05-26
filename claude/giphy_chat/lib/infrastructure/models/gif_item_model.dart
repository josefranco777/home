// lib/infrastructure/models/gif_item_model.dart

import '../../domain/entities/gif_item.dart';

class GifItemModel extends GifItem {
  const GifItemModel({
    required super.id,
    required super.title,
    required super.previewUrl,
    required super.originalUrl,
  });

  factory GifItemModel.fromJson(Map<String, dynamic> json) {
    final images = json['images'] as Map<String, dynamic>;
    final preview = images['fixed_width_small'] as Map<String, dynamic>;
    final original = images['original'] as Map<String, dynamic>;

    return GifItemModel(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      previewUrl: preview['url'] as String? ?? '',
      originalUrl: original['url'] as String? ?? '',
    );
  }
}
