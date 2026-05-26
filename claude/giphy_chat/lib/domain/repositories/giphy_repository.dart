// lib/domain/repositories/giphy_repository.dart

import '../entities/gif_item.dart';

abstract class GiphyRepository {
  Future<List<GifItem>> getTrending({int limit = 20});
  Future<List<GifItem>> searchGifs(String query, {int limit = 20});
}
