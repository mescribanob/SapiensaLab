import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/injection_container.dart';
import '../../core/network/api_client.dart';

class ChatMessage {
  final String role; // 'user' | 'assistant'
  final String content;
  ChatMessage({required this.role, required this.content});
}

class ChatController extends Notifier<List<ChatMessage>> {
  String? _conversationId;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  @override
  List<ChatMessage> build() => [
        ChatMessage(
          role: 'assistant',
          content: '¡Hola! Soy SapiensaBot, tu tutor de inglés. '
              'Pregúntame lo que quieras: gramática, vocabulario, expresiones, o pídeme un ejercicio. 🌱',
        ),
      ];

  Future<void> send(String text) async {
    if (_isLoading) return;
    _isLoading = true;
    state = [...state, ChatMessage(role: 'user', content: text)];
    final api = sl<ApiClient>();
    try {
      final res = await api.dio.post(
        '/ai-tutor/chat',
        data: {
          'message': text,
          if (_conversationId != null) 'conversationId': _conversationId,
        },
      );
      final data = res.data['data'] as Map<String, dynamic>;
      _conversationId = data['conversationId'] as String?;
      state = [
        ...state,
        ChatMessage(role: 'assistant', content: data['message'] as String),
      ];
    } catch (e) {
      state = [
        ...state,
        ChatMessage(
          role: 'assistant',
          content: 'Disculpa, ha habido un problema. ¿Puedes intentarlo de nuevo?',
        ),
      ];
    } finally {
      _isLoading = false;
    }
  }
}

final chatControllerProvider =
    NotifierProvider<ChatController, List<ChatMessage>>(ChatController.new);
