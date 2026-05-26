// lib/infrastructure/datasources/giphy_datasource_impl.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../domain/datasources/giphy_datasource.dart';
import '../../domain/entities/gif_item.dart';
import '../models/gif_item_model.dart';

class GiphyDatasourceImpl implements GiphyDatasource {
  // ⚠️ Reemplaza con tu API Key de https://developers.giphy.com
  static const String _apiKey = 'glws74mcKqq3fxVtTWrPG2GIpcGAVXff';
  static const String _baseUrl = 'https://api.giphy.com/v1/gifs';

  @override
  Future<List<GifItem>> getTrending({int limit = 20}) async {
    final uri = Uri.parse(
      '$_baseUrl/trending?api_key=$_apiKey&limit=$limit&rating=g',
    );
    return _fetchGifs(uri);
  }

  @override
  Future<List<GifItem>> searchGifs(String query, {int limit = 20}) async {
    final encoded = Uri.encodeComponent(query);
    final uri = Uri.parse(
      '$_baseUrl/search?api_key=$_apiKey&q=$encoded&limit=$limit&rating=g',
    );
    return _fetchGifs(uri);
  }

  Future<List<GifItem>> _fetchGifs(Uri uri) async {
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Error al obtener GIFs: ${response.statusCode}');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final data = json['data'] as List<dynamic>;
    return data
        .map((e) => GifItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
