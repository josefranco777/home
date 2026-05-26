// lib/domain/entities/message.dart

enum MessageType { text, gif }
enum MessageOwner { me, other }

class Message {
  final String id;
  final String content;       // texto o URL del GIF
  final MessageType type;
  final MessageOwner owner;
  final DateTime createdAt;

  const Message({
    required this.id,
    required this.content,
    required this.type,
    required this.owner,
    required this.createdAt,
  });
}
