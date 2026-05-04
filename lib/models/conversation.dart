class Conversation {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;

  Conversation({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
  });

  factory Conversation.fromMap(Map<String, dynamic> map) {
    return Conversation(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      time: map['time'] ?? '',
      unreadCount: map['unreadCount']?.toInt() ?? 0,
    );
  }
}
