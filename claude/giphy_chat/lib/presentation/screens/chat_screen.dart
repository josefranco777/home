// lib/presentation/screens/chat_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/message.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat/gif_picker.dart';
import '../widgets/chat/my_message_bubble.dart';
import '../widgets/chat/other_message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _textCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void dispose() {
    _textCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _send(ChatProvider provider) {
    provider.sendTextMessage(_textCtrl.text);
    _textCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage('assets/ex.png'),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ex ❤️',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
                Text('en línea',
                    style: TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Lista de mensajes
          Expanded(
            child: provider.messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.gif_box_outlined,
                            size: 64, color: Colors.white24),
                        const SizedBox(height: 12),
                        const Text('¡Envía un mensaje o un GIF!',
                            style: TextStyle(color: Colors.white38)),
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: _scrollCtrl,
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: provider.messages.length,
                    itemBuilder: (ctx, i) {
                      final msg = provider.messages[i];
                      return msg.owner == MessageOwner.me
                          ? MyMessageBubble(message: msg)
                          : OtherMessageBubble(message: msg);
                    },
                  ),
          ),

          // GIF Picker
          if (provider.showGifPicker) const GifPicker(),

          // Input bar
          Container(
            color: const Color(0xFF1F2C34),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                // Botón GIF
                IconButton(
                  icon: Icon(
                    Icons.gif_box,
                    color: provider.showGifPicker
                        ? Colors.tealAccent
                        : Colors.white54,
                    size: 28,
                  ),
                  onPressed: provider.toggleGifPicker,
                ),

                // TextField
                Expanded(
                  child: TextField(
                    controller: _textCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Escribe un mensaje...',
                      hintStyle: const TextStyle(color: Colors.white38),
                      filled: true,
                      fillColor: const Color(0xFF2A3942),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(provider),
                  ),
                ),

                const SizedBox(width: 6),

                // Botón enviar
                GestureDetector(
                  onTap: () => _send(provider),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
