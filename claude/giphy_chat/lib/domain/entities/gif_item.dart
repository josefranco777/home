// lib/domain/entities/gif_item.dart

class GifItem {
  final String id;
  final String title;
  final String previewUrl;   // versión pequeña para la grilla
  final String originalUrl;  // versión completa para enviar

  const GifItem({
    required this.id,
    required this.title,
    required this.previewUrl,
    required this.originalUrl,
  });
}
