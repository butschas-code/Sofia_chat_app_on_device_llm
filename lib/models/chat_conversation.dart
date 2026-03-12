/// A single chat conversation with a full message log.
class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.title,
    required this.messages,
    required this.createdAt,
  });

  final String id;
  final String title;
  final List<ChatMessage> messages;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'messages': messages.map((m) => {'id': m.id, 'role': m.role, 'text': m.text}).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static ChatConversation fromJson(Map<String, dynamic> json) {
    final messagesList = json['messages'] as List<dynamic>? ?? [];
    return ChatConversation(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Chat',
      messages: messagesList
          .map((m) => ChatMessage(
                id: (m as Map<String, dynamic>)['id'] as String? ?? '',
                role: (m['role'] as String?) ?? 'user',
                text: (m['text'] as String?) ?? '',
              ))
          .toList(),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  ChatConversation copyWith({
    String? id,
    String? title,
    List<ChatMessage>? messages,
    DateTime? createdAt,
  }) {
    return ChatConversation(
      id: id ?? this.id,
      title: title ?? this.title,
      messages: messages ?? List.from(this.messages),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ChatMessage {
  const ChatMessage({required this.id, required this.role, required this.text});

  final String id;
  final String role;
  final String text;

  ({String id, String role, String text}) toRecord() => (id: id, role: role, text: text);

  static ChatMessage fromRecord(({String id, String role, String text}) r) {
    return ChatMessage(id: r.id, role: r.role, text: r.text);
  }
}
