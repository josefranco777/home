// lib/presentation/widgets/chat/gif_picker.dart

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/chat_provider.dart';

class GifPicker extends StatefulWidget {
  const GifPicker({super.key});

  @override
  State<GifPicker> createState() => _GifPickerState();
}

class _GifPickerState extends State<GifPicker> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();

    return Container(
      height: 320,
      color: const Color(0xFF111B21),
      child: Column(
        children: [
          // Barra de búsqueda
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: TextField(
              controller: _searchCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Buscar GIFs...',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                suffixIcon: _searchCtrl.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.white38),
                        onPressed: () {
                          _searchCtrl.clear();
                          provider.searchGifs('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: const Color(0xFF2A3942),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (val) => provider.searchGifs(val),
            ),
          ),

          // Grid de GIFs
          Expanded(
            child: provider.isLoadingGifs
                ? const Center(child: CircularProgressIndicator(color: Colors.teal))
                : provider.gifs.isEmpty
                    ? const Center(
                        child: Text('No se encontraron GIFs',
                            style: TextStyle(color: Colors.white38)))
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                        ),
                        itemCount: provider.gifs.length,
                        itemBuilder: (ctx, i) {
                          final gif = provider.gifs[i];
                          return GestureDetector(
                            onTap: () => provider.sendGif(gif),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: gif.previewUrl,
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(
                                    color: const Color(0xFF2A3942)),
                                errorWidget: (_, __, ___) => Container(
                                    color: const Color(0xFF2A3942),
                                    child: const Icon(Icons.broken_image,
                                        color: Colors.white24)),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
