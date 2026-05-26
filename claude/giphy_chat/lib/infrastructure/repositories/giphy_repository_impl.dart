// lib/infrastructure/repositories/giphy_repository_impl.dart

import '../../domain/datasources/giphy_datasource.dart';
import '../../domain/entities/gif_item.dart';
import '../../domain/repositories/giphy_repository.dart';

class GiphyRepositoryImpl implements GiphyRepository {
  final GiphyDatasource datasource;

  GiphyRepositoryImpl({required this.datasource});

  @override
  Future<List<GifItem>> getTrending({int limit = 20}) {
    return datasource.getTrending(limit: limit);
  }

  @override
  Future<List<GifItem>> searchGifs(String query, {int limit = 20}) {
    return datasource.searchGifs(query, limit: limit);
  }
}
