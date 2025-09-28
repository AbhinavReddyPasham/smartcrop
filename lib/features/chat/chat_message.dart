class ChatMessage {
  final String role; // 'user', 'assistant', or 'system'
  final String text;
  final String? audioPath; // Local path to TTS audio if available

  ChatMessage({required this.role, required this.text, this.audioPath});

  bool get isUser => role == 'user';
}
