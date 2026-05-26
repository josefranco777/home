// lib/presentation/providers/chat_provider.dart

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/gif_item.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/giphy_repository.dart';

class ChatProvider extends ChangeNotifier {
  final GiphyRepository giphyRepository;
  final _uuid = const Uuid();

  ChatProvider({required this.giphyRepository});

  // Chat
  final List<Message> messages = [];

  // GIF picker
  List<GifItem> gifs = [];
  bool isLoadingGifs = false;
  bool showGifPicker = false;
  String searchQuery = '';

  // Enviar mensaje de texto
  void sendTextMessage(String text) {
    if (text.trim().isEmpty) return;
    messages.insert(
      0,
      Message(
        id: _uuid.v4(),
        content: text.trim(),
        type: MessageType.text,
        owner: MessageOwner.me,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
    _autoReply();
  }

  // Enviar GIF
  void sendGif(GifItem gif) {
    messages.insert(
      0,
      Message(
        id: _uuid.v4(),
        content: gif.originalUrl,
        type: MessageType.gif,
        owner: MessageOwner.me,
        createdAt: DateTime.now(),
      ),
    );
    showGifPicker = false;
    notifyListeners();
  }

  // Respuesta automática
  void _autoReply() async {
    await Future.delayed(const Duration(seconds: 1));
    // Responde con un GIF trending aleatorio
    try {
      final trending = await giphyRepository.getTrending(limit: 10);
      if (trending.isEmpty) return;
      trending.shuffle();
      messages.insert(
        0,
        Message(
          id: _uuid.v4(),
          content: trending.first.originalUrl,
          type: MessageType.gif,
          owner: MessageOwner.other,
          createdAt: DateTime.now(),
        ),
      );
      notifyListeners();
    } catch (_) {}
  }

  // Toggle picker de GIFs
  Future<void> toggleGifPicker() async {
    showGifPicker = !showGifPicker;
    notifyListeners();
    if (showGifPicker && gifs.isEmpty) {
      await loadTrending();
    }
  }

  // Cargar trending
  Future<void> loadTrending() async {
    isLoadingGifs = true;
    notifyListeners();
    try {
      gifs = await giphyRepository.getTrending();
    } catch (e) {
      gifs = [];
    }
    isLoadingGifs = false;
    notifyListeners();
  }

  // Buscar GIFs
  Future<void> searchGifs(String query) async {
    searchQuery = query;
    isLoadingGifs = true;
    notifyListeners();
    try {
      gifs = query.isEmpty
          ? await giphyRepository.getTrending()
          : await giphyRepository.searchGifs(query);
    } catch (e) {
      gifs = [];
    }
    isLoadingGifs = false;
    notifyListeners();
  }
}
