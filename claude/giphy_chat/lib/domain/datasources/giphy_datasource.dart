// lib/domain/datasources/giphy_datasource.dart

import '../entities/gif_item.dart';

abstract class GiphyDatasource {
  Future<List<GifItem>> getTrending({int limit = 20});
  Future<List<GifItem>> searchGifs(String query, {int limit = 20});
}
