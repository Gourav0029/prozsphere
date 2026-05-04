class Message {
  final String id;
  final String text;
  final bool isMe;
  final String time;

  Message({
    required this.id,
    required this.text,
    required this.isMe,
    required this.time,
  });

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      isMe: map['isMe'] ?? false,
      time: map['time'] ?? '',
    );
  }
}
