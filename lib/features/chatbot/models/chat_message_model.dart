class ChatMessageModel {
  final bool isUser;
  final String text;
  final String time;

  ChatMessageModel({
    required this.isUser,
    required this.text,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'isUser': isUser,
      'text': text,
      'time': time,
    };
  }

  factory ChatMessageModel.fromMap(Map<String, dynamic> map) {
    return ChatMessageModel(
      isUser: map['isUser'] as bool? ?? false,
      text: map['text'] as String? ?? '',
      time: map['time'] as String? ?? '',
    );
  }
}
